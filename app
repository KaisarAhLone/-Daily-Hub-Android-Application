package com.example.dailyhub

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            DailyHubApp()
        }
    }
}

@Composable
fun DailyHubApp() {

    var screen by remember { mutableStateOf("login") }

    when (screen) {
        "login" -> LoginScreen { screen = "home" }
        "home" -> HomeScreen(
            onNotes = { screen = "notes" },
            onReminder = { screen = "reminder" },
            onProfile = { screen = "profile" }
        )
        "notes" -> NotesScreen { screen = "home" }
        "reminder" -> ReminderScreen { screen = "home" }
        "profile" -> ProfileScreen { screen = "home" }
    }
}


// 🔐 Login Screen
@Composable
fun LoginScreen(onLogin: () -> Unit) {

    var username by remember { mutableStateOf("") }
    var password by remember { mutableStateOf("") }

    Column(
        modifier = Modifier.fillMaxSize().padding(20.dp),
        verticalArrangement = Arrangement.Center
    ) {

        Text("Daily Hub Login", style = MaterialTheme.typography.headlineMedium)

        Spacer(modifier = Modifier.height(20.dp))

        OutlinedTextField(value = username, onValueChange = { username = it }, label = { Text("Username") })

        Spacer(modifier = Modifier.height(10.dp))

        OutlinedTextField(value = password, onValueChange = { password = it }, label = { Text("Password") })

        Spacer(modifier = Modifier.height(20.dp))

        Button(onClick = onLogin) {
            Text("Login")
        }
    }
}


// 🏠 Home Screen
@Composable
fun HomeScreen(onNotes: () -> Unit, onReminder: () -> Unit, onProfile: () -> Unit) {

    Column(
        modifier = Modifier.fillMaxSize().padding(20.dp)
    ) {

        Text("Welcome to Daily Hub", style = MaterialTheme.typography.headlineMedium)

        Spacer(modifier = Modifier.height(30.dp))

        Button(onClick = onNotes) {
            Text("Notes")
        }

        Spacer(modifier = Modifier.height(10.dp))

        Button(onClick = onReminder) {
            Text("Reminders")
        }

        Spacer(modifier = Modifier.height(10.dp))

        Button(onClick = onProfile) {
            Text("Profile")
        }
    }
}


// 📝 Notes Screen
@Composable
fun NotesScreen(onBack: () -> Unit) {

    var note by remember { mutableStateOf("") }

    Column(
        modifier = Modifier.fillMaxSize().padding(20.dp)
    ) {

        Text("Notes", style = MaterialTheme.typography.headlineMedium)

        Spacer(modifier = Modifier.height(20.dp))

        OutlinedTextField(
            value = note,
            onValueChange = { note = it },
            label = { Text("Write note") }
        )

        Spacer(modifier = Modifier.height(20.dp))

        Button(onClick = onBack) {
            Text("Back")
        }
    }
}


// ⏰ Reminder Screen
@Composable
fun ReminderScreen(onBack: () -> Unit) {

    var reminder by remember { mutableStateOf("") }

    Column(
        modifier = Modifier.fillMaxSize().padding(20.dp)
    ) {

        Text("Reminders", style = MaterialTheme.typography.headlineMedium)

        Spacer(modifier = Modifier.height(20.dp))

        OutlinedTextField(
            value = reminder,
            onValueChange = { reminder = it },
            label = { Text("Set reminder") }
        )

        Spacer(modifier = Modifier.height(20.dp))

        Button(onClick = onBack) {
            Text("Back")
        }
    }
}


// ⚙️ Profile Screen
@Composable
fun ProfileScreen(onBack: () -> Unit) {

    Column(
        modifier = Modifier.fillMaxSize().padding(20.dp)
    ) {

        Text("Profile", style = MaterialTheme.typography.headlineMedium)

        Spacer(modifier = Modifier.height(20.dp))

        Text("Name: User")
        Text("Email: user@gmail.com")

        Spacer(modifier = Modifier.height(20.dp))

        Button(onClick = onBack) {
            Text("Back")
        }
    }
}
