//
//  ContentView.swift
//  instagram
//
//  Created by Hossein Valipour on 6/16/1404 AP.
//

import SwiftUI

struct InstagramCloneView: View {
    var body: some View {
        TabView {
            NavigationView {
                VStack(spacing: 0) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: 15) {
                            ForEach(0..<10) { _ in
                                StoryView(username: "Valipour")
                            }
                        }
                        .padding(.horizontal, 10)
                    }
                    .frame(height: 110)
                    .padding(.vertical, 8)
                    
                    ScrollView(.vertical) {
                        LazyVStack(spacing: 20) {
                            ForEach(0..<10) { _ in
                                PostView(username: "Hossein Valipour", description: "این یک تجربه جدید در یادگیری SwiftUI است!")
                            }
                        }
                        .padding(.top, 1)
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("Instagram")
                            .font(.system(size: 30, weight: .regular))
                            .fontWidth(.condensed)
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        HStack(spacing: 25) {
                            Image(systemName: "heart")
                            Image(systemName: "paperplane")
                        }
                    }
                }
            }
            .tabItem {
                Image(systemName: "house")
                Text("Home")
            }
            
            Text("Search")
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            
            Text("Add Post")
            .tabItem {
                Image(systemName: "plus.app")
                Text("Add")
            }
            
            Text("Reels")
            .tabItem {
                Image(systemName: "play.rectangle.on.rectangle")
                Text("Reels")
            }
            
            Text("Profile")
            .tabItem {
                Image(systemName: "person.circle")
                Text("Profile")
            }
        }
        .accentColor(.black)
    }
}

struct StoryView: View {
    var username: String
    
    var body: some View {
        VStack {
            ZStack(alignment: .center) {
                Circle()
                    .stroke(Color.pink, lineWidth: 3)
                    .frame(width: 75, height: 75)
                
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 68, height: 68)
                    .foregroundColor(.gray)
            }
            
            Text(username)
                .font(.caption)
        }
        .frame(width: 70)
    }
}

struct PostView: View {
    var username: String
    var description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 35, height: 35)
                    .foregroundColor(.gray)
                
                Text(username)
                    .font(.subheadline)
                    .fontWeight(.bold)
                
                Spacer()
                
                Image(systemName: "ellipsis")
            }
            .padding(.horizontal)
            .padding(.top)
            
            Image(systemName: "photo.fill")
                .resizable()
                .scaledToFill()
                .frame(height: 300)
                .clipped()
                .background(Color.gray.opacity(0.2)).padding(EdgeInsets(top: 8, leading: 0, bottom: 8, trailing: 0))
            
            HStack(spacing: 15) {
                Image(systemName: "heart")
                    .font(.title2)
                Image(systemName: "bubble.right")
                    .font(.title2)
                Image(systemName: "paperplane")
                    .font(.title2)
                Spacer()
                Image(systemName: "save")
                    .font(.title2)
            }
            .padding(.horizontal)
            .padding(.top, 8)
            
            Text(description)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal)
                .padding(.vertical)
            
        }
        .background(Color.white)
        .cornerRadius(10)
        .padding(.horizontal, 5)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)
    }
}

#Preview {
    InstagramCloneView()
}
