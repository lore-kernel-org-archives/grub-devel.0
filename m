Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dyvSH-0001D3-Jv
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2017 03:47:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mytbk920423@gmail.com>) id 1dyvSD-0001Bc-L3
	for grub-devel@gnu.org; Mon, 02 Oct 2017 03:47:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mytbk920423@gmail.com>) id 1dyvSC-0003W4-Ns
	for grub-devel@gnu.org; Mon, 02 Oct 2017 03:47:53 -0400
Received: from mail-io0-x229.google.com ([2607:f8b0:4001:c06::229]:43823)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mytbk920423@gmail.com>)
	id 1dyvSC-0003VW-J5
	for grub-devel@gnu.org; Mon, 02 Oct 2017 03:47:52 -0400
Received: by mail-io0-x229.google.com with SMTP id k101so4067412iod.0
	for <grub-devel@gnu.org>; Mon, 02 Oct 2017 00:47:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=ulnIXxAYvnifno94AOrCl72tFNRlm2xG6S+yIRsel+0=;
	b=aXsl+xOWnLP62YJW3a9uLd8r2g/K8liWZe9vWQfJW/kJJRjBwoKoUMih/Tob5gfCeo
	S2SF1SZ/g0XNTiaFFQjfxytGEiDGpViErdiAU0Yn5ErRVZ/Ca1bqjrogtam3YnrTd8Sv
	1TaN0FDlkf7dfAL0oIOzAXV6qK6E/h8VKGUcgX+GFgmSqwa6+E+Rb9uHO7gVxr2pldan
	1Bn1sR8cHDVcWXW9x6d9YFDWCzg2bvQFt1Z9X8lF3ZbuX6kcLeVwX+KIdTeKSy4hP8C6
	O6uhGTE4Q6DrQlsrSKCKSAs3TCQDCZY4buOk3gy+y6WWn58kSgYSpGcqVXXgBl20mQ05
	5gWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=ulnIXxAYvnifno94AOrCl72tFNRlm2xG6S+yIRsel+0=;
	b=kbS6CdAkuRe0vWPZ7AgXvCzoUaaSFYIx7zm2GFaaNm5+cPBHoDbwKav0YWVK0DuWie
	/pn+tzlv5svXcPEnytgT2Pxg35NvL0zcp8lEdyYaNcCFtQkeLH5tqh5VXu+4NbyOnokY
	NWOoILtyWXTPCjZXOBpfy88uVtuM9U+xQtJKeJ3VM65OmcpRfIyTF9oSati5FQnYoQ05
	A4obeXPk/dEkpDyEve0pujF6gfHJgq1N2VLkU+jptpAljYLJ4R+Wxs+O8pZNklfblmuo
	u4K0PBBuVZMS4Tp0KHK88vo1wQMYHLKW/5AAYfAYfBeIZlCkqqgfQLFrZ4+fHuUnb8yH
	qUlg==
X-Gm-Message-State: AMCzsaWqTVajPtaH+NFLqH8XMW3sJhSAiGlKae9P6ejRdcOChwupZZ2k
	3Rcq1sPuQqeNwvuROzTPLBixTYmo8iwgw8gIhaGO8qVW
X-Google-Smtp-Source: AOwi7QCBCSDjk/i8p+TwdzvuxWLcwzuNPxcZYT1fwcLV+PTNsVjZulbJw8PTwCUwVbx9PWBkcrZn3rZ7RgNAVBYSL7s=
X-Received: by 10.107.40.19 with SMTP id o19mr22904009ioo.120.1506930470170;
	Mon, 02 Oct 2017 00:47:50 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.2.61.81 with HTTP; Mon, 2 Oct 2017 00:47:49 -0700 (PDT)
From: Iru Cai <mytbk920423@gmail.com>
Date: Mon, 2 Oct 2017 15:47:49 +0800
Message-ID: <CALWv5jQaarwJu4q5DcnwjS0N88icf3KgQfJHpYxr-wcq8Gn37w@mail.gmail.com>
Subject: [grub] GRUB as coreboot payload freezes on HP Elitebooks
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a1141d026603618055a8b97b6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Oct 2017 07:47:56 -0000

--001a1141d026603618055a8b97b6
Content-Type: text/plain; charset="UTF-8"

Hi,

As I said in [coreboot Bug #141](https://ticket.coreboot.org/issues/141). I
then find that the initialization code of the keyboard is different from
the SeaBIOS one, which I think is the problem.

I found i8042_wait_read in SeaBIOS checks (status & I8042_STR_OBF) before a
keyboard read, but GRUB always checks (! KEYBOARD_COMMAND_ISREADY (grub_inb
(KEYBOARD_REG_STATUS))) which uses IBF bit. I tried to change it in
wait_ack and query_mode in GRUB, but GRUB freezes in another stage.

Can anyone help to solve this problem?

Thanks,
Iru

-- 
Please do not send me Microsoft Office/Apple iWork documents. Send
OpenDocument instead! http://fsf.org/campaigns/opendocument/

--001a1141d026603618055a8b97b6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<br><div><br>As I said in [coreboot Bug #141](<a href=
=3D"https://ticket.coreboot.org/issues/141">https://ticket.coreboot.org/iss=
ues/141</a>). I then find that the initialization code of the keyboard is d=
ifferent from the SeaBIOS one, which I think is the problem.</div><div><br>=
</div><div>I found i8042_wait_read in SeaBIOS checks (status &amp; I8042_ST=
R_OBF) before a keyboard read, but GRUB always checks (! KEYBOARD_COMMAND_I=
SREADY (grub_inb (KEYBOARD_REG_STATUS))) which uses IBF bit. I tried to cha=
nge it in wait_ack and query_mode in GRUB, but GRUB freezes in another stag=
e.</div><div><br></div><div>Can anyone help to solve this problem?<br></div=
><div><br></div><div>Thanks,<br></div><div>Iru<br></div><div><br></div><div=
>-- <br><div class=3D"gmail_signature"><div dir=3D"ltr">Please do not send =
me Microsoft Office/Apple iWork documents. Send OpenDocument instead! <a hr=
ef=3D"http://fsf.org/campaigns/opendocument/" target=3D"_blank">http://fsf.=
org/campaigns/opendocument/</a></div></div>
</div></div>

--001a1141d026603618055a8b97b6--

