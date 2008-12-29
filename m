Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LHMnR-0004i9-7B
	for mharc-grub-devel@gnu.org; Mon, 29 Dec 2008 13:24:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LHMnQ-0004i4-0e
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:24:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LHMnN-0004hs-KC
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:24:54 -0500
Received: from [199.232.76.173] (port=45625 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LHMnN-0004hp-FE
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:24:53 -0500
Received: from mail-ew0-f13.google.com ([209.85.219.13]:35439)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <luis.ontanon@gmail.com>) id 1LHMnN-0003dD-41
	for grub-devel@gnu.org; Mon, 29 Dec 2008 13:24:53 -0500
Received: by ewy6 with SMTP id 6so5415742ewy.18
	for <grub-devel@gnu.org>; Mon, 29 Dec 2008 10:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:mime-version:content-type:x-google-sender-auth;
	bh=DfV84fPRePHzzSgHCFFOVRAoqv7EGIDpBIgtqByz9J4=;
	b=t4G1+U6N1Rxj5RFb7sU5X0IHJ1E2heWAUIUGq8etZRVMpr9qGm6NbQx1zXsVg0DRdg
	u26AdMLeWEhtUs8r0Eat4gR8mZPKhL+IRSQ3U4KWa82MgOz2zZAeqUXCLHWAQy4LH7dz
	HcvVBCnXVPtuO1AO2vaXehlNHYRL8mARu7OaA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:mime-version:content-type
	:x-google-sender-auth;
	b=gkwFrBOh6nk6+MNc4lEa/awF6/gnKhastpCcveL81s+sghHJwiX5u4vBs8AumVCR/C
	1tAsMqpLz+o2MUXmx/Ef3rgabWREwZ6cuwn3FHSmDg3YMneAzaSvenDhex8aUnAFRiHI
	tzYncZzyiUN7cVpC5jigKDJd8cDsN4vlCUnrE=
Received: by 10.210.35.10 with SMTP id i10mr14302849ebi.46.1230575090867;
	Mon, 29 Dec 2008 10:24:50 -0800 (PST)
Received: by 10.210.109.4 with HTTP; Mon, 29 Dec 2008 10:24:50 -0800 (PST)
Message-ID: <f20d86b70812291024p2e759b03qad349b6a5a64ebfa@mail.gmail.com>
Date: Mon, 29 Dec 2008 19:24:50 +0100
From: "Luis EG Ontanon" <luis@ontanon.org>
Sender: luis.ontanon@gmail.com
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_51811_14142514.1230575090858"
X-Google-Sender-Auth: 02a4787df00c7c41
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: How do I read data from CMOS and pass it as a parameter to the
	kernel?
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
X-List-Received-Date: Mon, 29 Dec 2008 18:24:56 -0000

------=_Part_51811_14142514.1230575090858
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi folks,

In order to have the kernel knowing how to load an fsimage I need to read
some data from the cmos (I know how to do this in C) and then pass it to the
kernel as a parameter.

What do I have to read to become aware where/what to modify in order to
archieve my goal.

Thanks,

\Lego

-- 
This information is top security. When you have read it, destroy yourself.
-- Marshall McLuhan

------=_Part_51811_14142514.1230575090858
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi folks,<br><br>In order to have the kernel knowing how to load an fsimage I need to read some data from the cmos (I know how to do this in C) and then pass it to the kernel as a parameter.<br><br>What do I have to read to become aware where/what to modify in order to archieve my goal.<br>
<br>Thanks,<br><br>\Lego<br><br>-- <br>This information is top security. When you have read it, destroy yourself.<br>-- Marshall McLuhan<br>

------=_Part_51811_14142514.1230575090858--


