Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RdjvX-0005hl-L7
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2011 09:47:23 -0500
Received: from eggs.gnu.org ([140.186.70.92]:37613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agam8414@gmail.com>) id 1Rd60V-0003tL-0Y
	for grub-devel@gnu.org; Tue, 20 Dec 2011 15:09:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agam8414@gmail.com>) id 1Rd60T-0001mT-Rj
	for grub-devel@gnu.org; Tue, 20 Dec 2011 15:09:50 -0500
Received: from mail-vx0-f169.google.com ([209.85.220.169]:64147)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agam8414@gmail.com>) id 1Rd60T-0001mM-Ni
	for grub-devel@gnu.org; Tue, 20 Dec 2011 15:09:49 -0500
Received: by vcge1 with SMTP id e1so5115842vcg.0
	for <grub-devel@gnu.org>; Tue, 20 Dec 2011 12:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=iC/cJD0CLguwjY6SoNumcFKHIqU+iQtgNaEdTxtcHbo=;
	b=QBKoOUuNZgwAn+nAxOQM+0zanzdNekl67vzXUcb1/Ihx1hJPOdwLjkGoQHnuMj0eIg
	jFsICrovLUexwx1UjwSrbLHrSWPDpJ+GOiAm4/al2b466RaaxFuQUTCa9gzKgo711Frz
	vlYPMItBPBwW4L0rq+uBYsbkRiV96/yqShOiE=
MIME-Version: 1.0
Received: by 10.220.213.137 with SMTP id gw9mr2654655vcb.3.1324411788765; Tue,
	20 Dec 2011 12:09:48 -0800 (PST)
Received: by 10.52.183.134 with HTTP; Tue, 20 Dec 2011 12:09:48 -0800 (PST)
Date: Tue, 20 Dec 2011 21:09:48 +0100
Message-ID: <CA+CZt=fvumjKVJOM1HFob-zMAyGmX73tkicpGYw88Q8NTmBcrA@mail.gmail.com>
Subject: Problem with booting any non-linux iso from grub2 menu
From: =?ISO-8859-1?Q?Alejandro_Gonz=E1lez_de_Aguilar?= <agam8414@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=bcaec54ee65634a8a104b48ba603
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.220.169
X-Mailman-Approved-At: Thu, 22 Dec 2011 09:47:22 -0500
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
X-List-Received-Date: Tue, 20 Dec 2011 20:09:55 -0000

--bcaec54ee65634a8a104b48ba603
Content-Type: text/plain; charset=ISO-8859-1

Dear Grub2's developer team,

I've spent several days trying to do something I get using grub4dos:

- booting a Windows 7 Installer ISO (with bootmgr) from the menu and...
- booting a Hiren's Boot Cd ISO also from the menu

Other ISO's (any linux-based iso) work fine.

Could you, please, tell me exactly what I have to write in the .cfg file to
boot a Windows 7 (and XP, if it is not much..) ISO ? And what about Hiren's
Boot CD??

I have to say that I've looked for those topics on Google, and there isn't
anybody who solves the problem...or that is my conclusion after hours and
hours looking by Google...And in the official manuals (and non-official
others) I've found for Grub or Grub2, also say nothing to respect.

Please, help me!

Best regards.

--bcaec54ee65634a8a104b48ba603
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Dear Grub2&#39;s developer team,<br><br>I&#39;ve spent several days trying =
to do something I get using grub4dos:<br><br>- booting a Windows 7 Installe=
r ISO (with bootmgr) from the menu and...<br>- booting a Hiren&#39;s Boot C=
d ISO also from the menu<br>
<br>Other ISO&#39;s (any linux-based iso) work fine.<br><br>Could you, plea=
se, tell me exactly what I have to write in the .cfg file to boot a Windows=
 7 (and XP, if it is not much..) ISO ? And what about Hiren&#39;s Boot CD??=
<br>
<br>I have to say that I&#39;ve looked for those topics on Google, and ther=
e isn&#39;t anybody who solves the problem...or that is my conclusion after=
 hours and hours looking by Google...And in the official manuals (and non-o=
fficial others) I&#39;ve found for Grub or Grub2, also say nothing to respe=
ct.<br>
<br>Please, help me!<br><br>Best regards.<br>

--bcaec54ee65634a8a104b48ba603--

