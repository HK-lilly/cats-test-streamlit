import streamlit as st

st.title("CATS Deploy Test App")
st.write("Hello from Lilly CATS!")

name = st.text_input("Your name")
if name:
    st.success(f"Hi {name}, deployment works!")
