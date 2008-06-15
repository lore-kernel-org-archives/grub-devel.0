Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7pug-0001VP-2D
	for mharc-grub-devel@gnu.org; Sun, 15 Jun 2008 06:56:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7pud-0001UC-BD
	for grub-devel@gnu.org; Sun, 15 Jun 2008 06:56:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7pub-0001TP-6H
	for grub-devel@gnu.org; Sun, 15 Jun 2008 06:56:42 -0400
Received: from [199.232.76.173] (port=51752 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7pub-0001TD-0N
	for grub-devel@gnu.org; Sun, 15 Jun 2008 06:56:41 -0400
Received: from wx-out-0506.google.com ([66.249.82.230]:38111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1K7puZ-000127-5S
	for grub-devel@gnu.org; Sun, 15 Jun 2008 06:56:39 -0400
Received: by wx-out-0506.google.com with SMTP id h28so2064577wxd.24
	for <grub-devel@gnu.org>; Sun, 15 Jun 2008 03:56:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=jV2VorIMKXZnphtUEDitb4zt/S1Vsdy7wp7+OfEqYiU=;
	b=fQu1w0LI+4mBWYMcd3m6Hv4E0sFfQ3Mdgh4+AOpKn73z30/8kuO9MlpTmWjjp5xjie
	YmnJlr88eJvOYwzQLt7LIr36Z3c9eRxinNiQORL9W3vLnWF9peAG7J/PgVbFIWJCtjz4
	iE4Y3Clmbl6dFwVy+4MVtkchfRSvHqs1CBa60=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=BjVXd/LM+wW2gJshkenZNrJxD0luOSKuiWKiXTvtVFXs0goBHcNAnkAVtF9md7Mr6+
	+zzK2EcChm80Zh5yxwQJuICdyojq+RA+siAGQxUfYtNAIj8OyUz2GxavON3M0mrDLslz
	4iHJ6xTevIOapyKh2WqEGBO2YZIMj9aNEvkAI=
Received: by 10.70.56.6 with SMTP id e6mr5981543wxa.71.1213527392433;
	Sun, 15 Jun 2008 03:56:32 -0700 (PDT)
Received: by 10.70.117.1 with HTTP; Sun, 15 Jun 2008 03:56:30 -0700 (PDT)
Message-ID: <5cc84b460806150356i5a0a729dn57f2c81b452c14b1@mail.gmail.com>
Date: Sun, 15 Jun 2008 11:56:30 +0100
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_7483_27751084.1213527392321"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: minor bug fix in SFS filesystem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 15 Jun 2008 10:56:43 -0000

------=_Part_7483_27751084.1213527392321
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Im resubmitting an individual patch by Alain Greppin which was originaly
provided as part of a much larger patch (and declined for that reason).


2008-03-08  Alain Greppin  <al@chilibi.org>
 * fs/sfs.c (grub_sfs_read_extent ): Fix the count of nodes in extent-btree
which is written as big endian on disk.


Index: fs/sfs.c
===================================================================
--- fs/sfs.c    (revision 27991)
+++ fs/sfs.c    (working copy)
@@ -172,7 +172,8 @@
          return grub_errno;
        }

-      for (i = 0; i < tree->nodes; i++)
+      grub_uint16_t nodescount = grub_be_to_cpu16(tree->nodes);
+      for (i = 0; i < nodescount; i++)
        {

#define EXTNODE(tree, index)                                           \
@@ -189,7 +190,7 @@

          /* In case the last node is reached just use that one, it is
             the right match.  */
-         if (i + 1 == tree->nodes && !tree->leaf)
+         if (i + 1 == nodescount && !tree->leaf)
            {
              next = grub_be_to_cpu32 (EXTNODE (tree, i)->data);
              break;

------=_Part_7483_27751084.1213527392321
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Im resubmitting an individual patch by Alain Greppin&nbsp;which was originaly</div>
<div>provided as part of a much larger patch (and declined for that reason).</div>
<div>&nbsp;</div>
<div>&nbsp;</div>
<div>2008-03-08&nbsp; Alain Greppin&nbsp; &lt;<a href="mailto:al@chilibi.org">al@chilibi.org</a>&gt;</div>
<div>&nbsp;* fs/sfs.c (grub_sfs_read_extent ): Fix the count of nodes in extent-btree which is written as big endian on disk.<br></div>
<div>&nbsp;</div>
<div>&nbsp;</div>
<div>Index: fs/sfs.c<br>===================================================================<br>--- fs/sfs.c&nbsp;&nbsp;&nbsp; (revision 27991)<br>+++ fs/sfs.c&nbsp;&nbsp;&nbsp; (working copy)<br>@@ -172,7 +172,8 @@<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return grub_errno;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br><br>-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (i = 0; i &lt; tree-&gt;nodes; i++)<br>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_uint16_t nodescount = grub_be_to_cpu16(tree-&gt;nodes);<br>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; for (i = 0; i &lt; nodescount; i++)<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br><br>#define EXTNODE(tree, index)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; \<br>
@@ -189,7 +190,7 @@<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* In case the last node is reached just use that one, it is<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; the right match.&nbsp; */<br>-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (i + 1 == tree-&gt;nodes &amp;&amp; !tree-&gt;leaf)<br>+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (i + 1 == nodescount &amp;&amp; !tree-&gt;leaf)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; next = grub_be_to_cpu32 (EXTNODE (tree, i)-&gt;data);<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br></div>
<div>&nbsp;</div>

------=_Part_7483_27751084.1213527392321--


