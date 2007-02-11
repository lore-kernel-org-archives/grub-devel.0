Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HG97H-0002Pv-CV
	for mharc-grub-devel@gnu.org; Sun, 11 Feb 2007 02:27:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HG97F-0002Oq-BZ
	for grub-devel@gnu.org; Sun, 11 Feb 2007 02:27:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HG97C-0002OJ-PX
	for grub-devel@gnu.org; Sun, 11 Feb 2007 02:27:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HG97C-0002OD-Gr
	for grub-devel@gnu.org; Sun, 11 Feb 2007 02:27:14 -0500
Received: from nz-out-0506.google.com ([64.233.162.224])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HG97C-0005bd-0g
	for grub-devel@gnu.org; Sun, 11 Feb 2007 02:27:14 -0500
Received: by nz-out-0506.google.com with SMTP id s1so1192710nze
	for <grub-devel@gnu.org>; Sat, 10 Feb 2007 23:27:13 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=csI2Scj5CCZ8BQpfo8Zxgz+N/JjLpiFLeBzr1jIbMgd0tK+NdTbjhFgdA9SfQE7BZe8HyFWnijm0weha4sW3MO6JP6cHgTgplATiRqDE03dIWLWGervLbGX1ruq3JIAkabMdTYQopa/rJyop1qJX2kXEUQyPl80ErHMlNFUMYwM=
Received: by 10.65.54.9 with SMTP id g9mr18540369qbk.1171178833283;
	Sat, 10 Feb 2007 23:27:13 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Sat, 10 Feb 2007 23:27:13 -0800 (PST)
Message-ID: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
Date: Sun, 11 Feb 2007 01:27:13 -0600
From: "Jerone Young" <jerone@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: grub config file reading is busted in CVS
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
X-List-Received-Date: Sun, 11 Feb 2007 07:27:17 -0000

Trying to get grub to read from grub.cfg file with the current code in
CVS appears to be busted.  Release 1.95 works fine and can read the
grub.cfg file without a problem automatically. But with code in CVS it
nolonger reads it automatically (meaning no nice bootup menu), and if
you do read it in via the "configfile" command you get to the menu,
BUT it will not load the kernel from the configuration (this config
file works fine with 1.95 release). If you try and load from the menu
you get "error: You need to load the kernel first.". Any ideas what
may be causing this in CVS, is there active development on some pieces
not yet done ?


