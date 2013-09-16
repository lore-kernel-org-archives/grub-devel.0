Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VLUVe-0004eB-Jf
	for mharc-grub-devel@gnu.org; Mon, 16 Sep 2013 04:50:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLUVZ-0004e3-CS
	for grub-devel@gnu.org; Mon, 16 Sep 2013 04:50:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLUVU-0004Bc-J4
	for grub-devel@gnu.org; Mon, 16 Sep 2013 04:50:13 -0400
Received: from mail-we0-x22c.google.com ([2a00:1450:400c:c03::22c]:46704)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VLUVU-0004Ah-CU
	for grub-devel@gnu.org; Mon, 16 Sep 2013 04:50:08 -0400
Received: by mail-we0-f172.google.com with SMTP id w61so3316831wes.17
	for <grub-devel@gnu.org>; Mon, 16 Sep 2013 01:50:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=G99y4GA4C78T3gE9jWXJCiv86H+7Ch4fxkFJPot2etg=;
	b=uge1V4g6LnYAJW22lr34U7O9kQ/k6tmad4ZsoeeWRUpJ8HeusY1rU2ClgZ1rbRyK6q
	ceDPVR5r3YcOzvSEQ1CcJIi1+MMB+WtW2yFtByq29YvH5Qu8g+rYRSQ6B3buCYXsGpH9
	iq/S0RZY9sNvcQt3TsD6VdO1YsF3kK/oSRroHP2DTSnotTZJDDg4YKxenjT8HuGk5KOx
	XlGr6ZGnjiBB+V2Q+MMF+M2IMelFIkUAjWOJ1qX9pD6EQbQmxWNNSYiDmWHAzQiEOWVh
	8C9kneBjP2cx7DhMRDrLj5sd0LNrUUeXSz4Uz1pfsUdBD9rAhdLgdW84ihl/WuId6usC
	xOkw==
X-Received: by 10.180.76.48 with SMTP id h16mr12497809wiw.32.1379321406983;
	Mon, 16 Sep 2013 01:50:06 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.194.30.6 with HTTP; Mon, 16 Sep 2013 01:49:46 -0700 (PDT)
From: Yang Bai <hamo.by@gmail.com>
Date: Mon, 16 Sep 2013 16:49:46 +0800
Message-ID: <CAO_0yfO+S5+2jjHZGe1Uh9Q4Nw+t+tx1iLWTWm9M0ZhL0yJSWg@mail.gmail.com>
Subject: [RFC] [PATCH] Allow user defined key to interupt sleep command
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Sep 2013 08:50:18 -0000

Hi all,
At now, sleep --interruptible 3 can only be interupted by ESC key.
With this patch, we can special a key such as sleep --interruptible
f10 3 and we can type F10 to interrupt the sleep. This can work as a
hotkey handler.

Modified some code borrowed from [PATCH] Allow hotkeys to interrupt hidden menu.

=== modified file 'grub-core/commands/sleep.c'
--- grub-core/commands/sleep.c 2013-07-11 14:02:22 +0000
+++ grub-core/commands/sleep.c 2013-09-16 08:29:33 +0000
@@ -30,7 +30,7 @@
 static const struct grub_arg_option options[] =
   {
     {"verbose", 'v', 0, N_("Verbose countdown."), 0, 0},
-    {"interruptible", 'i', 0, N_("Allow to interrupt with ESC."), 0, 0},
+    {"interruptible", 'i', 0, N_("Allow to interrupt with one key."),
0, ARG_TYPE_STRING},
     {0, 0, 0, 0, 0, 0}
   };

@@ -46,16 +46,61 @@
   grub_refresh ();
 }

+static struct
+{
+  char *name;
+  int key;
+} function_key_aliases[] =
+  {
+    {"f1", GRUB_TERM_KEY_F1},
+    {"f2", GRUB_TERM_KEY_F2},
+    {"f3", GRUB_TERM_KEY_F3},
+    {"f4", GRUB_TERM_KEY_F4},
+    {"f5", GRUB_TERM_KEY_F5},
+    {"f6", GRUB_TERM_KEY_F6},
+    {"f7", GRUB_TERM_KEY_F7},
+    {"f8", GRUB_TERM_KEY_F8},
+    {"f9", GRUB_TERM_KEY_F9},
+    {"f10", GRUB_TERM_KEY_F10},
+    {"f11", GRUB_TERM_KEY_F11},
+    {"f12", GRUB_TERM_KEY_F12},
+    {"tab", GRUB_TERM_TAB},
+    {"backspace", GRUB_TERM_BACKSPACE},
+    {"esc", GRUB_TERM_ESC},
+  };
+
+static int
+grub_get_keycode_from_str (const char *name)
+{
+  unsigned i;
+  if (!name)
+    return 0;
+
+  int n = grub_strlen (name);
+
+  /* User gives a char */
+  if (n == 1)
+    return name[0];
+
+  /* check for special keys. */
+  for (i = 0; i < ARRAY_SIZE (function_key_aliases); i++)
+    if (grub_strcmp (name, function_key_aliases[i].name) == 0)
+      return function_key_aliases[i].key;
+
+  /* fallback to ESC */
+  return GRUB_TERM_ESC;
+}
+
 /* Based on grub_millisleep() from kern/generic/millisleep.c.  */
 static int
-grub_interruptible_millisleep (grub_uint32_t ms)
+grub_interruptible_millisleep (grub_uint32_t ms, int key)
 {
   grub_uint64_t start;

   start = grub_get_time_ms ();

   while (grub_get_time_ms () - start < ms)
-    if (grub_getkey_noblock () == GRUB_TERM_ESC)
+    if (grub_getkey_noblock () == key)
       return 1;

   return 0;
@@ -65,7 +110,7 @@
 grub_cmd_sleep (grub_extcmd_context_t ctxt, int argc, char **args)
 {
   struct grub_arg_list *state = ctxt->state;
-  int n;
+  int n, key;

   if (argc != 1)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument expected"));
@@ -82,6 +127,9 @@

   pos = grub_term_save_pos ();

+  if (state[1].set)
+    key = grub_get_keycode_from_str (state[1].arg);
+
   for (; n; n--)
     {
       if (state[0].set)
@@ -89,7 +137,7 @@

       if (state[1].set)
  {
-  if (grub_interruptible_millisleep (1000))
+  if (grub_interruptible_millisleep (1000, key))
     return 1;
  }
       else

