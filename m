Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCH0K-0007p2-Gu
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 11:08:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCH0I-0007nr-Bg
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:08:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCH0G-0007mc-H4
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:08:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCH0G-0007mT-Ba
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:08:36 -0500
Received: from wa-out-1112.google.com ([209.85.146.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oleg.strikov@gmail.com>) id 1JCH0G-0005bR-1d
	for grub-devel@gnu.org; Tue, 08 Jan 2008 11:08:36 -0500
Received: by wa-out-1112.google.com with SMTP id k34so13321494wah.10
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 08:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=H/Yrtu2mdyO+mHiJO4KOAp9lvEOSddc7ZWGLFogV7AQ=;
	b=cZrUK9oMtH0LsurThUbGgpPsUiAb27Un8Ev5ZDD+ZBo9SKsXYMRlLKZxT1U4xS9sHPggmmQUEAx6ky3sdJLl0QbtrD5wEWwO+TCNkxDhyTYMyHwQiLFICV8nZLApOYHtxoPvVeCVWcuvQ1TQbKUYHGAaR2f+BPqWPcP6GuepRY0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=DQHfgN1f66QOnFHBx0Om61NZ+m/dualLMwbzIYAa9f1fTTBWkWCmfkkQ7CIam+jCz0FTxTCs4jyvg4D9HDp2h+zngrZLJi3vA9hqdG/O0Wge5J2SMmbW4Dr4J9x4o47vDwGodZTkD+B6GPZ3JC3RV4ObPgG9p/0uJQ5oQ79x+Ic=
Received: by 10.114.184.7 with SMTP id h7mr1724848waf.28.1199808515123;
	Tue, 08 Jan 2008 08:08:35 -0800 (PST)
Received: by 10.114.255.15 with HTTP; Tue, 8 Jan 2008 08:08:35 -0800 (PST)
Message-ID: <94a0ccbc0801080808t3cca167bg6ceea43e791ef56e@mail.gmail.com>
Date: Tue, 8 Jan 2008 16:08:35 +0000
From: "Oleg Strikov" <oleg.strikov@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_5535_4914700.1199808515110"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Grub Security Modules :)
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
X-List-Received-Date: Tue, 08 Jan 2008 16:08:38 -0000

------=_Part_5535_4914700.1199808515110
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good Day!
I'm gonna create some grub2 security extensions to make fully functional High
Assurance Bootloader. Now a have some pre-alpha code, but it seems to be
functional in short time.
I'm exporting some code from gnupg (gpl v.3) project (RSA and MD5 impl). Is
it correct?

Will it be usable for grub2 development?

Thanks

------=_Part_5535_4914700.1199808515110
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Good Day!<br>I&#39;m gonna create some grub2 security extensions to make fully functional <font size="-1">High Assurance Bootloader. Now a have some pre-alpha code, but it seems to be functional in short time.<br>I&#39;m exporting some code from gnupg (gpl 
v.3) project (RSA and MD5 impl). Is it correct?<br><br>Will it be usable for grub2 development?<br><br>Thanks<br></font>

------=_Part_5535_4914700.1199808515110--


