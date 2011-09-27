Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R8dUh-0006kI-MP
	for mharc-grub-devel@gnu.org; Tue, 27 Sep 2011 15:39:07 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34467)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8dUf-0006kB-89
	for grub-devel@gnu.org; Tue, 27 Sep 2011 15:39:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8dUd-0006Gq-V9
	for grub-devel@gnu.org; Tue, 27 Sep 2011 15:39:05 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:57888)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8dUd-0006GN-QI
	for grub-devel@gnu.org; Tue, 27 Sep 2011 15:39:03 -0400
Received: from ucsinet24.oracle.com (ucsinet24.oracle.com [156.151.31.67])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p8RJcw87026893
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Tue, 27 Sep 2011 19:39:00 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by ucsinet24.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p8RJXI0t029814
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 27 Sep 2011 19:33:19 GMT
Received: from abhmt107.oracle.com (abhmt107.oracle.com [141.146.116.59])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p8RJcqcf016667
	for <grub-devel@gnu.org>; Tue, 27 Sep 2011 14:38:52 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Sep 2011 12:38:51 -0700
Date: Tue, 27 Sep 2011 12:38:36 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Reset grub_errno after embedding test on non-fatal
	failures
In-Reply-To: <4E80E16E.8070607@gmail.com>
Message-ID: <alpine.GSO.2.00.1109271236360.101470@oretfbsg>
References: <4E80E041.5050503@dell.com> <4E80E16E.8070607@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: ucsinet24.oracle.com [156.151.31.67]
X-CT-RefId: str=0001.0A090202.4E822654.010B,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Tue, 27 Sep 2011 19:39:06 -0000

Hi,

   I finally got fed up with having no 'c' to continue when pager was set to 
1.  This may be a bit hackish, so I'm bracing for the flame ;), but it's here 
if it'll help someone else.


--------------
--- grub-core/normal/term.c     2011-04-10 11:56:23 +0000
+++ grub-core/normal/term.c     2011-09-27 19:33:34 +0000
@@ -40,7 +40,7 @@
  static struct term_state *term_states = NULL;

  /* If the more pager is active.  */
-static int grub_more;
+int grub_more, real_grub_more;

  static void
  putcode_real (grub_uint32_t code, struct grub_term_output *term);
@@ -60,11 +60,11 @@
    grub_uint16_t *pos;
    grub_term_output_t term;
    grub_uint32_t *unicode_str, *unicode_last_position;
+  const char *PROMPT_STRING = "--MORE-- ('c' to disable paging for the remainder of this command)";

    pos = grub_term_save_pos ();

-  grub_utf8_to_ucs4_alloc ("--MORE--", &unicode_str,
-                          &unicode_last_position);
+  grub_utf8_to_ucs4_alloc (PROMPT_STRING, &unicode_str, &unicode_last_position);

    if (!unicode_str)
      {
@@ -87,7 +87,7 @@
    /* Remove the message.  */
    grub_term_restore_pos (pos);
    FOR_ACTIVE_TERM_OUTPUTS(term)
-    grub_print_spaces (term, 8);
+    grub_print_spaces (term, grub_strlen(PROMPT_STRING));
    grub_term_restore_pos (pos);
    grub_free (pos);

@@ -99,6 +99,11 @@
        for (state = term_states; state; state = state->next)
         state->num_lines--;
      }
+  else if (key == 'c' || key == 'C')
+    {
+      grub_more = 0;
+      grub_normal_reset_more ();
+    }
    else
      grub_normal_reset_more ();
  }
@@ -107,9 +112,10 @@
  grub_set_more (int onoff)
  {
    if (onoff == 1)
-    grub_more++;
-  else
-    grub_more--;
+    real_grub_more++;
+  else if (real_grub_more > 0)
+    real_grub_more--;
+  grub_more = real_grub_more;
    grub_normal_reset_more ();
  }


=== modified file 'grub-core/script/execute.c'
--- grub-core/script/execute.c  2010-12-02 09:31:06 +0000
+++ grub-core/script/execute.c  2011-09-27 19:25:12 +0000
@@ -445,11 +445,13 @@
  {
    int ret;
    char errnobuf[ERRNO_DIGITS_MAX + 1];
+  extern int grub_more, real_grub_more;

    if (cmd == 0)
      return 0;

    ret = cmd->exec (cmd);
+  grub_more = real_grub_more;

    grub_snprintf (errnobuf, sizeof (errnobuf), "%d", ret);
    grub_env_set ("?", errnobuf);


