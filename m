Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRfjb-0002nx-0d
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2015 08:11:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRfjU-0002d3-KC
	for grub-devel@gnu.org; Tue, 18 Aug 2015 08:11:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRfjT-0007oo-T5
	for grub-devel@gnu.org; Tue, 18 Aug 2015 08:11:12 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:36163)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZRfjT-0007od-HZ
	for grub-devel@gnu.org; Tue, 18 Aug 2015 08:11:11 -0400
Received: by oiev193 with SMTP id v193so98187251oie.3
	for <grub-devel@gnu.org>; Tue, 18 Aug 2015 05:11:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=V3sKmKBgGj0rEn8UEP/ycTv42NA7Uffuqyr99nxoHRk=;
	b=Tw6komZBestq3E/fwK7T7mRdhreaAemQvSf6fU3XStPgiDtw5HWE07JMVIEgIgWr1T
	0+WiM9LhXsSIv3M2IOn+5sM0vUQcQ28F8/dHlcVEkEVUBXf6enL7/uwK1FvmbwpHSp4E
	h20/wBpvGcN9x+0I25B7CT0PPUhccHhIRArTkFPb7V7px48mnRuXmd2S4aUcjBmo7E8R
	ksoYyzy3FVHxcl/25ypa2scOwzMZzyDA3nY/Mv7vBPO8Lh+K7CKJ1jh0Vpx2FX2eMAgr
	8zz5jvsVF2CDmJdvpIOcPpheeVVIcuK3PhZKRY5u9Sq1HHU9rjUYKLiP1jOMWOvXvby5
	eyIw==
MIME-Version: 1.0
X-Received: by 10.202.77.78 with SMTP id a75mr5418237oib.32.1439899870829;
	Tue, 18 Aug 2015 05:11:10 -0700 (PDT)
Received: by 10.202.224.139 with HTTP; Tue, 18 Aug 2015 05:11:10 -0700 (PDT)
In-Reply-To: <1439847705.3248.24.camel@users.sourceforge.net>
References: <1439847705.3248.24.camel@users.sourceforge.net>
Date: Tue, 18 Aug 2015 15:11:10 +0300
Message-ID: <CAA91j0Uns0UO3u3NAeepCtAQ+fuadvfzGWqBo2UOz+AsEpybqw@mail.gmail.com>
Subject: Re: Keyboard not working with QEMU and coreboot and GRUB payload
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Tue, 18 Aug 2015 12:11:17 -0000

On Tue, Aug 18, 2015 at 12:41 AM, Paul Menzel
<paulepanter@users.sourceforge.net> wrote:
> Dear GRUB folks,
>
>
> just a note that using QEMU with coreboot and GRUB payload, I am unable
> to enter anything.
>
> Using libpayload based payloads, the keyboard works, so I think it=E2=80=
=99s
> GRUB related.
>

Does it work with any earlier GRUB version?

