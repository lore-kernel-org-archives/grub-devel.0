Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPEDt-0002aL-6K
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 13:56:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40950)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1aPEDp-0002aA-RW
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:56:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1aPEDo-0004cW-7K
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:56:41 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35775)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1aPEDn-0004cS-OL
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:56:40 -0500
Received: by mail-wm0-x242.google.com with SMTP id l66so11487373wml.2
	for <grub-devel@gnu.org>; Fri, 29 Jan 2016 10:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=aVWnrt9x5x1k4tOpG5CByCSsFXqUlwzri475ACTpJ5E=;
	b=0Bi29rE3/kc3dYX396QrqP9h+W2MeRLbWoXcp+fwtvkQaqdvDVdyYZU9v6EV7OyZfw
	IUrZiYvUIsiX5jUhkYmhVtNxcWrvwdCa2AlgHfA8HEmqMmQsJXpVAoasRZBX1iQ0/Luv
	rXBO4zEmlcDE+F30cOpi/TOshPAjvJnjJFwOs/kZxS05FDYT2TyTOUSnU+OVoFyf1pR0
	QWCn4uSsgF86jwrGfjr1fD3DdlXikUcz+DvMlOUACbwHQZ9vcsFS5edQ5kaVzFsm32d0
	A39V+/FCJqOifGcG+S8Rg5230q5Uu/KK0c+L1EeaC4/z3IHk7LXrsYnBSqZjxMm9m2Cs
	HiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=aVWnrt9x5x1k4tOpG5CByCSsFXqUlwzri475ACTpJ5E=;
	b=fQUM1iJ25IzzvtuhRIPgFn/iZ6pnyFNJ9nH/DfCSerUXDNgQjoaUZHFfx6Or7ysckd
	p3KAGhWf/NtFlpa+mrSziVFGbUnVKqtyrpEqlkZdajOJIVziZIBcR++VqS55UOgGzrYH
	5Wo0wu3uNdM9tQefZmQzy7RJ7X2GiwBzeFarNzwMKngDqfIYQ7XZC8LGuQ0gSI7KiA+s
	txJFEZ4vzenFQcZNapymxYZiuItr0keRCyOCApueD8+HdFZ3no52+WdbzsP6YOYoUcWr
	yLg7g5H0oBXE/Xo1QvcQ/+D4C4uxYHW62VywtCrqYGXvLmmhKv0D8QgiBhk6jl4U+vko
	J9HQ==
X-Gm-Message-State: AG10YOS9LlflN3BfqDRfAWg3Gg6hjFWgEhYNQ14joxRAwfiNGTCviByCkRW5bmbYJFyivn9WjfhTBolaOXhlxw==
MIME-Version: 1.0
X-Received: by 10.194.52.8 with SMTP id p8mr10210181wjo.62.1454093798564; Fri,
	29 Jan 2016 10:56:38 -0800 (PST)
Received: by 10.27.188.197 with HTTP; Fri, 29 Jan 2016 10:56:38 -0800 (PST)
In-Reply-To: <4e65ec6c24e6f28976d3458bdfcb9e15@shealevy.com>
References: <1cf383303135546a37c29c688f85327142ac55fc@atmail.dreamhost.com>
	<39de9fe252169e0cb83b1216667ea879e555a70c@atmail.dreamhost.com>
	<CAA91j0UzAEvBSdvThzX3PZmCTQjsH98udw3=4hLDr5weN-szfw@mail.gmail.com>
	<4e65ec6c24e6f28976d3458bdfcb9e15@shealevy.com>
Date: Fri, 29 Jan 2016 19:56:38 +0100
Message-ID: <CAN9vWDL+=wzJzJ-F04a432WjY+2bXQ8f50r=f9OvtEkAK2-t=g@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b873f8055757c052a7d98aa
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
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
X-List-Received-Date: Fri, 29 Jan 2016 18:56:43 -0000

--047d7b873f8055757c052a7d98aa
Content-Type: text/plain; charset=UTF-8

I think we should create a new loader(maybe separating common linux and
android code into a lib) for this rather than a filesystem because it would
simplify grub.cfg files.
Also in case we'll ever need to support 2ndloader(I'm like 99% sure this
will never happen though) it would be easier to implement this in the
android loader rather than adding another command for that.

On Fri, Jan 29, 2016 at 3:12 PM, Shea Levy <shea@shealevy.com> wrote:

> On 2016-01-29 04:18, Andrei Borzenkov wrote:
>
>> On Fri, Jan 29, 2016 at 2:48 AM,  <shea@shealevy.com> wrote:
>>
>>> Is it important that this go the "dedicated loader" route? It looks like
>>> quite a bit of work to abstract out the functionality of the "linux" and
>>> "initrd" commands in a way that enables reuse from other commands.
>>>
>>>
>> "It needs work" is rather weak argument against doing something.
>>
>> Actually it is not that much work, at least for initial
>> implementation. You could use "anonymous" files that are instantiated
>> on the fly (see verify command for example how to do it); that needs
>> minimal changes to linux/initrd to split out front end part that opens
>> files. All further processing would then be shared.
>>
>>
> OK, will take this approach.
>
>
>>
>>> The main reason was that it wasn't clear how to easily reuse the code in
>>> the
>>> linux module to load the kernel and initrd; a secondary reason is to
>>> allow
>>> overriding the kernel command line or whatever provided in the bootimg.
>>> If
>>>
>>
>> Dealing with stored command line on grub shell level is not simpler
>> due to fun with word splitting and quoting. Working with it in C would
>> be easier. But here again is the question if we can treat Android as
>> Linux. E.g. does Android support (or required to support) vga and mem
>> parameters? If not, this part is obviously redundant.
>>
>>
> At least for android-x86 (the part I'm most familiar with), android is
> just a normal Linux as far as bootloading/command line is concerned.
>
>
>
>> Nothing prevents Android command from supporting extra kernel
>> arguments that override stored command line.
>>
>> there is a relatively straightforward path to fix the first one, though,
>>> I'm
>>> happy to do that and figure out ways to override later once the need
>>> actually arises, if ever.
>>>
>>> ~Shea
>>>
>>>
>>>
>>> ----- Original Message -----
>>> From:
>>> "The development of GNU GRUB" <grub-devel@gnu.org>
>>>
>>> To:
>>> "The development of GNU GRUB" <grub-devel@gnu.org>
>>> Cc:
>>> "Shea Levy" <shea@shealevy.com>
>>> Sent:
>>> Wed, 27 Jan 2016 10:22:34 +0300
>>> Subject:
>>> Re: [PATCH v2] Initial support for the android bootimg filesystem.
>>>
>>>
>>> On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy.com> wrote:
>>>
>>>> Currently, the kernel and, if present, the ramdisk are made available as
>>>> regular files.
>>>>
>>>
>>> ...
>>>
>>>> +
>>>> +struct boot_img_hdr
>>>> +{
>>>> + uint8_t magic[BOOT_MAGIC_SIZE];
>>>> +
>>>> + uint32_t kernel_size;
>>>> + uint32_t kernel_addr;
>>>> +
>>>> + uint32_t ramdisk_size;
>>>> + uint32_t ramdisk_addr;
>>>> +
>>>> + uint32_t second_size;
>>>> + uint32_t second_addr;
>>>> +
>>>> + uint32_t tags_addr;
>>>> + uint32_t page_size;
>>>> + uint32_t unused[2];
>>>> +
>>>> + uint8_t name[BOOT_NAME_SIZE];
>>>> +
>>>> + uint8_t cmdline[BOOT_ARGS_SIZE];
>>>> +
>>>> + uint32_t id[8];
>>>> +
>>>> + uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];
>>>> +} GRUB_PACKED;
>>>> +
>>>>
>>>
>>> What is the use case for exposing it as filesystem in the first place?
>>> Dedicated android loader that reads them looks more logical.
>>>
>>> Should this layout/content ever change in the future it will be near
>>> to impossible to modify without breaking unknown number of users
>>> relying on it; while simple
>>>
>>> android hd1,msdos4
>>>
>>> can transparently handle any forward and backward compatibility
>>> without impacting existing grub.cfg.
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b873f8055757c052a7d98aa
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I think we should create a new loader(maybe separating com=
mon linux and android code into a lib) for this rather than a filesystem be=
cause it would simplify grub.cfg files.<div>Also in case we&#39;ll ever nee=
d to support 2ndloader(I&#39;m like 99% sure this will never happen though)=
 it would be easier to implement this in the android loader rather than add=
ing another command for that.<br><div class=3D"gmail_extra"><br><div class=
=3D"gmail_quote">On Fri, Jan 29, 2016 at 3:12 PM, Shea Levy <span dir=3D"lt=
r">&lt;<a href=3D"mailto:shea@shealevy.com" target=3D"_blank">shea@shealevy=
.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D=
"">On 2016-01-29 04:18, Andrei Borzenkov wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
On Fri, Jan 29, 2016 at 2:48 AM,=C2=A0 &lt;<a href=3D"mailto:shea@shealevy.=
com" target=3D"_blank">shea@shealevy.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Is it important that this go the &quot;dedicated loader&quot; route? It loo=
ks like<br>
quite a bit of work to abstract out the functionality of the &quot;linux&qu=
ot; and<br>
&quot;initrd&quot; commands in a way that enables reuse from other commands=
.<br>
<br>
</blockquote>
<br>
&quot;It needs work&quot; is rather weak argument against doing something.<=
br>
<br>
Actually it is not that much work, at least for initial<br>
implementation. You could use &quot;anonymous&quot; files that are instanti=
ated<br>
on the fly (see verify command for example how to do it); that needs<br>
minimal changes to linux/initrd to split out front end part that opens<br>
files. All further processing would then be shared.<br>
<br>
</blockquote>
<br></span>
OK, will take this approach.<span class=3D""><br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
The main reason was that it wasn&#39;t clear how to easily reuse the code i=
n the<br>
linux module to load the kernel and initrd; a secondary reason is to allow<=
br>
overriding the kernel command line or whatever provided in the bootimg. If<=
br>
</blockquote>
<br>
Dealing with stored command line on grub shell level is not simpler<br>
due to fun with word splitting and quoting. Working with it in C would<br>
be easier. But here again is the question if we can treat Android as<br>
Linux. E.g. does Android support (or required to support) vga and mem<br>
parameters? If not, this part is obviously redundant.<br>
<br>
</blockquote>
<br></span>
At least for android-x86 (the part I&#39;m most familiar with), android is =
just a normal Linux as far as bootloading/command line is concerned.<div cl=
ass=3D"HOEnZb"><div class=3D"h5"><br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
Nothing prevents Android command from supporting extra kernel<br>
arguments that override stored command line.<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
there is a relatively straightforward path to fix the first one, though, I&=
#39;m<br>
happy to do that and figure out ways to override later once the need<br>
actually arises, if ever.<br>
<br>
~Shea<br>
<br>
<br>
<br>
----- Original Message -----<br>
From:<br>
&quot;The development of GNU GRUB&quot; &lt;<a href=3D"mailto:grub-devel@gn=
u.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
<br>
To:<br>
&quot;The development of GNU GRUB&quot; &lt;<a href=3D"mailto:grub-devel@gn=
u.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
Cc:<br>
&quot;Shea Levy&quot; &lt;<a href=3D"mailto:shea@shealevy.com" target=3D"_b=
lank">shea@shealevy.com</a>&gt;<br>
Sent:<br>
Wed, 27 Jan 2016 10:22:34 +0300<br>
Subject:<br>
Re: [PATCH v2] Initial support for the android bootimg filesystem.<br>
<br>
<br>
On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy &lt;<a href=3D"mailto:shea@shea=
levy.com" target=3D"_blank">shea@shealevy.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Currently, the kernel and, if present, the ramdisk are made available as<br=
>
regular files.<br>
</blockquote>
<br>
...<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
+<br>
+struct boot_img_hdr<br>
+{<br>
+ uint8_t magic[BOOT_MAGIC_SIZE];<br>
+<br>
+ uint32_t kernel_size;<br>
+ uint32_t kernel_addr;<br>
+<br>
+ uint32_t ramdisk_size;<br>
+ uint32_t ramdisk_addr;<br>
+<br>
+ uint32_t second_size;<br>
+ uint32_t second_addr;<br>
+<br>
+ uint32_t tags_addr;<br>
+ uint32_t page_size;<br>
+ uint32_t unused[2];<br>
+<br>
+ uint8_t name[BOOT_NAME_SIZE];<br>
+<br>
+ uint8_t cmdline[BOOT_ARGS_SIZE];<br>
+<br>
+ uint32_t id[8];<br>
+<br>
+ uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];<br>
+} GRUB_PACKED;<br>
+<br>
</blockquote>
<br>
What is the use case for exposing it as filesystem in the first place?<br>
Dedicated android loader that reads them looks more logical.<br>
<br>
Should this layout/content ever change in the future it will be near<br>
to impossible to modify without breaking unknown number of users<br>
relying on it; while simple<br>
<br>
android hd1,msdos4<br>
<br>
can transparently handle any forward and backward compatibility<br>
without impacting existing grub.cfg.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</div></div></blockquote></div><br></div></div></div>

--047d7b873f8055757c052a7d98aa--

