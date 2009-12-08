Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NI9Sl-0007yb-70
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2009 18:27:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NI9Si-0007vY-SS
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:27:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NI9Sf-0007qD-2J
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:27:20 -0500
Received: from [199.232.76.173] (port=45608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NI9Se-0007pQ-CJ
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:27:16 -0500
Received: from mail-pw0-f47.google.com ([209.85.160.47]:64444)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <nando4eva@gmail.com>) id 1NI9Se-0006ga-5v
	for grub-devel@gnu.org; Tue, 08 Dec 2009 18:27:16 -0500
Received: by pwi1 with SMTP id 1so1466618pwi.26
	for <grub-devel@gnu.org>; Tue, 08 Dec 2009 15:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=G1LySLLiDh/vE1LKjbTTHpVFO/mKohoATuFuGQwQOms=;
	b=pDLNMH6ILMMMetxlJ9mUZ5mwaIKHchn+1nzp07OKV2UDtxOftcJnSDvuN3Mek8noMN
	tSyQEKf8bVAm8aaJQQ5ohWn/LqCMwD35cIE/IpkFmEsbDzaMI3/F8gwk3w4tNG0XFyY/
	4EG/I/CPdHxY7tlCBae508cF1kE+j+WNGcNjg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=nWNvytYV+xXmF99r1ZwIMOWBDYY3WZzqhzDmK28Zv45alTRzaji/N2BacgbmqsbN8W
	Hou1dxxN+g+x8pAQzVWlJC3TdeJj67UnCrsJ9R1ykKoLn6kDLW8OaTtDMqqA10Ihu73W
	wZag67sd4JE43Hux4cBJMNuc/2uGHZL/iFM3s=
MIME-Version: 1.0
Received: by 10.142.8.9 with SMTP id 9mr912276wfh.67.1260314834685; Tue, 08 
	Dec 2009 15:27:14 -0800 (PST)
Date: Wed, 9 Dec 2009 10:27:14 +1100
Message-ID: <4116f8730912081527x68a1b08fna00a51c761814e46@mail.gmail.com>
From: Nando <nando4eva@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502ae3906cfbe047a3feaf1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Request: hdparm module with -X <transfer mode>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Dec 2009 23:27:21 -0000

--00504502ae3906cfbe047a3feaf1
Content-Type: text/plain; charset=ISO-8859-1

Hi Grub2 Devel team,

I was pleasantly surprised when I saw a hdparm module as part of grub2. So I
tried the -X <transfer mode> parameter as is provided by the linux command
line finding it isn't implemented. eg:

# hdparm -X udma5 /dev/sda

Can the development team consider adding this feature? A number of ppl's
bios is incorrectly setting interfaces to UDMA2/MDMA2, particularly on pata
optical drive interfaces which users are using a 2.5" HDDs instead via an
optical bay caddy. The workaround being to wait for a (slow) Linux/Windows
boot and then typing the above commandline. Doing this at the grub2
bootloader level being more preferable.

Nando

--00504502ae3906cfbe047a3feaf1
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi Grub2 Devel team,<br><br>I was pleasantly surprised when I saw a hdparm =
module as part of grub2. So I tried the -X &lt;transfer mode&gt; parameter =
as is provided by the linux command line finding it isn&#39;t implemented. =
eg:<br>
<br># hdparm -X udma5 /dev/sda<br><br>Can the development team consider add=
ing this feature? A number of ppl&#39;s bios is incorrectly setting interfa=
ces to UDMA2/MDMA2, particularly on pata optical drive interfaces which use=
rs are using a 2.5&quot; HDDs instead via an optical bay caddy. The workaro=
und being to wait for a (slow) Linux/Windows boot and then typing the above=
 commandline. Doing this at the grub2 bootloader level being more preferabl=
e.<br>
<br>Nando<br>

--00504502ae3906cfbe047a3feaf1--


