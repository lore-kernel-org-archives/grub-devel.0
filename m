Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YR1wv-0006Ix-4o
	for mharc-grub-devel@gnu.org; Thu, 26 Feb 2015 12:10:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR1wt-0006Fa-4t
	for grub-devel@gnu.org; Thu, 26 Feb 2015 12:10:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR1wp-0001Oj-4u
	for grub-devel@gnu.org; Thu, 26 Feb 2015 12:10:07 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:43911)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YR1wo-0001Np-UX
	for grub-devel@gnu.org; Thu, 26 Feb 2015 12:10:03 -0500
Received: by wesu56 with SMTP id u56so12840886wes.10
	for <grub-devel@gnu.org>; Thu, 26 Feb 2015 09:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=3lDq+NR16kcHfrpxiXf+0ufraYtLop057+0HYq0DXTI=;
	b=AQZDTANfuk0H8SnNbLq4oAvuhW0vTxXFk31wz/4pvsq0v+cfBsqfk55EErnxzd4lwF
	f+j6t0Wg8Akz+VfukJOWdlHXjikb9nR4+HeqXq6WleHzv1TeZlQPvGrsM/N1gCRmuBAi
	AzavPE8UWGY+Ke06xM9zHtp0D2apYQOLo+1Je7Mlw+J8hE+iesbwGtQH9b28Hoo1ESoz
	E+Sam3BC0HKNQv7TrUwoIUbJAfl9lJdIAQ1HGJq+EqXeGnkZ8bBtciKuOBMAQV4Ce85M
	viMLsiwcrNltcd/dE4fRFeuJqySju30i1yJGGqG8qrXLHJENQo0X2zHf3uswl8Kh7CtQ
	YCYw==
MIME-Version: 1.0
X-Received: by 10.180.21.210 with SMTP id x18mr50772008wie.78.1424970602251;
	Thu, 26 Feb 2015 09:10:02 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Thu, 26 Feb 2015 09:10:02 -0800 (PST)
In-Reply-To: <54EF4D5B.6030305@gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<20150225154540.GR4278@bivouac.eciton.net>
	<20150225162352.GT4278@bivouac.eciton.net>
	<CAN9vWDJpRWdmu1e54=x5X887PHHPMrR7wFyru46HR4AjD+uVCQ@mail.gmail.com>
	<CAEaD8JPUMrRGEHqz0-QU2T9QX69Nx6ixAdW3e+MjWWoyYcAHxQ@mail.gmail.com>
	<CAN9vWDJxY5qgvBrtHXkT5jdYNGO9nsjp7Ud2axku=1yndWUOpA@mail.gmail.com>
	<54EF4D5B.6030305@gmail.com>
Date: Thu, 26 Feb 2015 18:10:02 +0100
Message-ID: <CAN9vWD+DVxgwVQpDx5bAgsrokpO6XKTMxUe4sEOUAN8W1oRKfQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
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
X-List-Received-Date: Thu, 26 Feb 2015 17:10:08 -0000

Is there a way to create a performance profile so I can see what
exactly needs so much time? I don't have JTAG but maybe UART+GDB could
help with that.

adding prints is kind of annoying :D

On Thu, Feb 26, 2015 at 5:44 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 25.02.2015 19:46, Michael Zimmermann wrote:
>>
>> I'm still questioning the efficiency
>> math operations because on slow devices there are other bottlenecks of
>> the same kind(like de/compression).
>
> That's pure speculation at that point. GRUB has 3 compression algorithms:
> - minilzo. Has some divisions in parts which GRUB doesn't use. Those part=
s
> are easily disablable and I'll just do so.
> - gzip. Uses division only in zlib header check. I'll optimise it a littl=
e
> but it's only one division in header check, not in compressed data body.
> - xz. No divisions
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

