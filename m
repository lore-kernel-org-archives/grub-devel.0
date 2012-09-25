Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGN2K-0000hT-AT
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 00:46:20 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGN2H-0000fx-Qj
	for grub-devel@gnu.org; Tue, 25 Sep 2012 00:46:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGN2G-0001fE-Gs
	for grub-devel@gnu.org; Tue, 25 Sep 2012 00:46:17 -0400
Received: from mail-gh0-f169.google.com ([209.85.160.169]:64542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TGN2G-0001f8-9Q
	for grub-devel@gnu.org; Tue, 25 Sep 2012 00:46:16 -0400
Received: by ghrr1 with SMTP id r1so1958987ghr.0
	for <grub-devel@gnu.org>; Mon, 24 Sep 2012 21:46:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=CUu66CA1s+T3AUcpGn2dfmC05H1fm6ALZH7wZe+chfs=;
	b=n1iJpjyhU6e8G/jZ7kZlXHAIBFCLGWDJodzkPNI7ly/IDb+5aNPoweROY4LD6IiaaM
	X91f0u0uHV4880sv+LYrN7HU3dNmGxSTHEEqJVTSLpuQW5LBvIiuOZW5texzNWAL8o4F
	QMJErpSxxXHFq2TDImU7h6JVg7ZmU3QCpbDeQ8PrHwUr7fcs/3g0v9bvPP56d9AzjqV3
	v8VhTeeyO9HE98XXCowLR62ZZiT1Kl6CXB6QSzQ1rEpsmExN14DIG8+BPHLf8+bLq0lg
	NE1v1uYW4hUSUzDQr60lZq5fsnHNlCc5kGHPxNu0+rY1m6/BhLNFKlGWJb2Rq3L1YP0Z
	on9Q==
MIME-Version: 1.0
Received: by 10.236.117.33 with SMTP id i21mr14818957yhh.81.1348548375547;
	Mon, 24 Sep 2012 21:46:15 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.100.206.9 with HTTP; Mon, 24 Sep 2012 21:46:15 -0700 (PDT)
In-Reply-To: <1348512057.1612.10.camel@opensuse.site>
References: <1348469509-21079-1-git-send-email-mchang@suse.com>
	<506029C8.8000804@kiilerich.com>
	<1348512057.1612.10.camel@opensuse.site>
Date: Tue, 25 Sep 2012 12:46:15 +0800
X-Google-Sender-Auth: LYB4H57vDEKl02CA_zj1zuS5j_M
Message-ID: <CAOx4COX8hjEBrWgTx8_PO-m9sB-Wy4zf3V8iBWU_nUo=9-913w@mail.gmail.com>
Subject: Re: [PATCH] suppress error message "/grub2/locale/en.mo.gz not found"
From: Michael Chang <mchang@suse.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 25 Sep 2012 04:46:19 -0000

2012/9/25 Andrey Borzenkov <arvidjaar@gmail.com>:
> =F7 =F0=CE., 24/09/2012 =D7 11:37 +0200, Mads Kiilerich =D0=C9=DB=C5=D4:
>> On 09/24/2012 08:51 AM, Michael Chang wrote:
>> > We don't insert gettext module if message catalog file missing to
>> > prevent error message from being logged.
>> >
>> > Signed-off-by: Michael Chang <mchang@suse.com>
>> > ---
>> >   util/grub.d/00_header.in |   10 +++++++---
>> >   1 files changed, 7 insertions(+), 3 deletions(-)
>> >
>> > diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
>> > index bb34ef2..d438d52 100644
>> > --- a/util/grub.d/00_header.in
>> > +++ b/util/grub.d/00_header.in
>> > @@ -182,10 +182,14 @@ EOF
>> >
>> >   # Gettext variables and module
>> >   if [ "x${LANG}" !=3D "xC" ] ; then
>>
>> Couldn't / sholdn't this check be replaced by the new check you introduc=
e?
>>
>> > +# We don't insert gettext module if message catalog file missing
>> > +# To prevent error message from being logged (bnc#771393)
>>
>> That seems like a reference to some (internal Suse?) bugtracker? To me
>> it is https://bugzilla.redhat.com/show_bug.cgi?id=3D817187 , but I guess
>> https://savannah.gnu.org/bugs/?35880 is the best reference.
>>
>> >     cat << EOF
>> > -  set locale_dir=3D\$prefix/locale
>> > -  set lang=3D${grub_lang}
>> > -  insmod gettext
>> > +  if [ -f "\$prefix/locale/${grub_lang}.mo" ] ; then
>> > +    set locale_dir=3D\$prefix/locale
>> > +    set lang=3D${grub_lang}
>> > +    insmod gettext
>> > +  fi
>> >   EOF
>> >   fi
>>
>> I'm +1 for the principle, but does it really work for real world locales
>> like de_DE which will use de.mo on runtime?
>>
>
> No. It does not, except for zh_CN and zh_TW.
>
>> I would guess that it also should handle all the logic in gettext.c
>> grub_gettext_init_ext() and grub_mofile_open_lang() and how these
>> functions are invoked: .gz extension, _CC stripping and
>> primary/secondary locale_dir.
>>
>
> What about removing this error message altogether? Under OS gettext does
> not complaint when catalog does not exist; why should it do it here?
> Having English interface is enough indication that message catalog was
> not found.

I agree with you. IMHO the problem is it's not emitted directly from
gettext module but from common underlying fs level, removing it would
lead to other message which is fatal be ignored as well.

Another question is : Is there any other good method offered by grub2
to check the files existence that we could test before calling
grub_file_open() in gettext.c ? Anybody has good idea on this ?

Thanks,
Michael

>
> -andrey
>
>

