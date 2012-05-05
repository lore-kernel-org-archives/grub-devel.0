Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SQmjN-0002wQ-4O
	for mharc-grub-devel@gnu.org; Sat, 05 May 2012 17:41:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41819)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQmjL-0002w9-6S
	for grub-devel@gnu.org; Sat, 05 May 2012 17:41:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQmjI-00070Y-M4
	for grub-devel@gnu.org; Sat, 05 May 2012 17:41:30 -0400
Received: from mail-ob0-f169.google.com ([209.85.214.169]:48350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1SQmjI-00070G-ED
	for grub-devel@gnu.org; Sat, 05 May 2012 17:41:28 -0400
Received: by obbwd18 with SMTP id wd18so7374328obb.0
	for <grub-devel@gnu.org>; Sat, 05 May 2012 14:41:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=U43vvkcJnU2eAJKOEcEj9Mn61o1ovZhw/rEvQwdhKFU=;
	b=JGhMEVH+oOlLrL4jogTM5KySr1QbKrPwz0JwwzLHFFMSIo/rhnsLSZBa9fHYer0YHw
	RfRmp4kDw6KKbQ/ioow4PVe283SX1eJaeszHXyvTV2QGDwUEwnaIXuLrmjCNLZqw8ETK
	PY+O2Wjo9iiGiDMn+qYyvD7DblwdhnmbbwBj6zhLYE1nM0LzeVS8wN619Pl15H/3yc6y
	3OU4yfKgi/6JtLHDPP5KX2iXX7aZTR7smlia7YqZm3vJTDwkgC++B3DaBh9Q0URbSnBh
	RBY6YRp9eR08hhyg4dBUqaKlwwOBunnVyJCO8c4ImeSdzKKR8W7dpQ2IPgJR5SNZkgIU
	I5aQ==
MIME-Version: 1.0
Received: by 10.50.196.195 with SMTP id io3mr3514589igc.39.1336254086388; Sat,
	05 May 2012 14:41:26 -0700 (PDT)
Received: by 10.50.6.169 with HTTP; Sat, 5 May 2012 14:41:26 -0700 (PDT)
In-Reply-To: <4FA555DB.6010009@gmail.com>
References: <CAHCtW1jo_B4A0Ma3==7vaS7RV+Sgk693W2gVy+aCMheko55u7Q@mail.gmail.com>
	<4FA555DB.6010009@gmail.com>
Date: Sat, 5 May 2012 23:41:26 +0200
Message-ID: <CAHCtW1jZOiFvvn7LgbNUK5gQszo-zLU6+s4tMkKtug+vStMsSw@mail.gmail.com>
Subject: Re: How to modify "grub-pc/install_devices" without dpkg-reconfigure
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=14dae9341193261b6d04bf50e6be
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sat, 05 May 2012 21:41:32 -0000

--14dae9341193261b6d04bf50e6be
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le samedi 5 mai 2012, Vladimir '=CF=86-coder/phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :
> On 05.05.2012 18:02, yannubuntu@gmail.com wrote:
>> Dear GRUB devs,
>> First of all, thanks for your work.
>>
>> The "debconf-show grub-pc" command shows a list of parameters,
>> including "grub-pc/install_devices".
>> Where is located the file where this "grub-pc/install_devices"
>> parameter is located, please?
> This is not upstream matter. Please contact your distro.

ok, i will. thank you. (by chance if someone on this list knows the answer
for any major distro, he can tell me by private mail. )

--14dae9341193261b6d04bf50e6be
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>Le samedi 5 mai 2012, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbi=
nenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; a =
=C3=A9crit=C2=A0:<br>&gt; On 05.05.2012 18:02, <a href=3D"mailto:yannubuntu=
@gmail.com">yannubuntu@gmail.com</a> wrote:<br>
&gt;&gt; Dear GRUB devs,<br>&gt;&gt; First of all, thanks for your work.<br=
>&gt;&gt;<br>&gt;&gt; The &quot;debconf-show grub-pc&quot; command shows a =
list of parameters,<br>&gt;&gt; including &quot;grub-pc/install_devices&quo=
t;.<br>
&gt;&gt; Where is located the file where this &quot;grub-pc/install_devices=
&quot;<br>&gt;&gt; parameter is located, please?<br>&gt; This is not upstre=
am matter. Please contact your distro.<br><br>ok, i will. thank you. (by ch=
ance if someone on this list knows the answer for any major distro, he can =
tell me by private mail. )<br>
<br><br>

--14dae9341193261b6d04bf50e6be--

