Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lth7y-0004tB-6N
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 07:48:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lth7w-0004sJ-FX
	for grub-devel@gnu.org; Tue, 14 Apr 2009 07:48:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lth7s-0004s3-Mn
	for grub-devel@gnu.org; Tue, 14 Apr 2009 07:48:32 -0400
Received: from [199.232.76.173] (port=37885 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lth7s-0004ru-Gx
	for grub-devel@gnu.org; Tue, 14 Apr 2009 07:48:28 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:10439)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Lth7r-0008Oi-Ky
	for grub-devel@gnu.org; Tue, 14 Apr 2009 07:48:28 -0400
Received: by rv-out-0708.google.com with SMTP id f25so2959524rvb.6
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 04:48:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=HTwiUA3IEjewsAMtcqlkOsAGzwd0Q210GSacX2hc/HU=;
	b=wtNPyj88J5Jv7ldsJrhptHjfhtraw4bFA3nNeBDKVIwyEDj4K5Zc/HWsfqSTuTCl/M
	I7agg6grqF0ofv4m7oi2PxYJFjVCT7Hsfnr4IbcA8FlFc4tXRRI+J6u/CPDSQAOds6oZ
	jxCSCvf5vBHJsFNjm/5/jItMXApNAnKpjcSVc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=kxVqaR7FiciEidWxQNdhiNFPWKkfczPFQVC3f3Q8Qx++/wIla0NcC65L+BEucqoyad
	da82UmW7q87s2V9btDtyMRwZOkHdShQpfsE2Cr9dZfE60M3W8U0eTGECfweB321RVuI3
	zWJVvxQBJzSVGqu9eMWTQ6zdbx5gs//ifJl9Q=
MIME-Version: 1.0
Received: by 10.143.8.10 with SMTP id l10mr3058703wfi.175.1239709706695; Tue, 
	14 Apr 2009 04:48:26 -0700 (PDT)
In-Reply-To: <48f46e890904140417n6aeae534t7efaa7aa9434bd8f@mail.gmail.com>
References: <200904041830.27016.okuji@enbug.org>
	<ca0f59980904040553l373bdd4blcec0379fd5af4de7@mail.gmail.com>
	<ca0f59980904060943v5a5dc23aj20086b88f653bb50@mail.gmail.com>
	<200904070937.47193.okuji@enbug.org>
	<ca0f59980904062225o392401f0sf77a59c7a796bcfe@mail.gmail.com>
	<48f46e890904090723p63dcf4cxedc7f3c347b9908@mail.gmail.com>
	<9C597192-9E40-4894-9354-58047308B32F@mac.com>
	<48f46e890904140417n6aeae534t7efaa7aa9434bd8f@mail.gmail.com>
Date: Tue, 14 Apr 2009 21:48:26 +1000
Message-ID: <48f46e890904140448g2bb5acb1u876905d70f7cd5a2@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636e90c32b1345d0467826844
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: no commit allowed under discussion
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
X-List-Received-Date: Tue, 14 Apr 2009 11:48:32 -0000

--001636e90c32b1345d0467826844
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I posted binaries from grub2 rev 2074 with all modules, for further
evaluation -
 http://ubuntuforums.org/showpost.php?p=7061606&postcount=595

(post #595 grub2074.tar.gz )

On Tue, Apr 14, 2009 at 9:17 PM, Peter Cros <pxwpxw8@gmail.com> wrote:

> Hi,
> SVN rev 2074 should be good for Xserve1,1 and 1,2 according to tests we ran
> at ubuntu forums.
>
>
> On Tue, Apr 14, 2009 at 6:23 PM, Drew Rosen <drewsta@mac.com> wrote:
>
>> Hi Peter Cros,
>>
>> If you need anyone to run tests on the Xserve, I have a score of machines
>> that we want to use on Linux...
>>
>>
>>
>>
>> On Apr 9, 2009, at 7:23 AM, Peter Cros wrote:
>>
>>  Hi,
>>> It will be good to get this resolved and on SVN grub2 so people
>>> (ubuntuforums) can build for Apple efi with the latest 'hacks'
>>> (fakebios, loadbios etc) found necessary in testing. Particlarly
>>> Xserve which requires efi boot.
>>>
>>>
>>> On 4/7/09, Bean <bean123ch@gmail.com> wrote:
>>>
>>>> On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji <okuji@enbug.org>
>>>> wrote:
>>>>
>>>>> On Tuesday 07 April 2009 01:43:17 Bean wrote:
>>>>>
>>>>>> On Sat, Apr 4, 2009 at 8:53 PM, Bean <bean123ch@gmail.com> wrote:
>>>>>>
>>>>>>> On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji <okuji@enbug.org>
>>>>>>>
>>>>>> wrote:
>>>>>
>>>>>>  I've undone r2063, since we're still discussing how to / not to split
>>>>>>>> modules. Bean, you must respect teamwork. If you are unable to
>>>>>>>> follow
>>>>>>>> such a fundamental rule, I will have to disable your permission.
>>>>>>>>
>>>>>>>
>>>>>>> Hi,
>>>>>>>
>>>>>>> I thought the previous mail is about replacing grub_printf with
>>>>>>> grub_dprint, I'm ok with that. This patch has been in mail list for
>>>>>>> sometime, it is essential to get a working display in intel macs.
>>>>>>>
>>>>>>
>>>>>> Hi,
>>>>>>
>>>>>> How about this patch ? The split is necessary as it introduces new
>>>>>> command loadbios and fakebios that uses the fake_bios_data function,
>>>>>> and it would be ugly to put them all inside linux.c.
>>>>>>
>>>>>
>>>>> Do you have any strong reason to make loadbios and fakebios separate? I
>>>>> think
>>>>> the overhead is negligible.
>>>>>
>>>>
>>>> Hi,
>>>>
>>>> loadbios and fakebios are sort of like hacks for the efi platform, I
>>>> think they shouldn't be placed in the linux loader. Also, by moving
>>>> the platform dependent code out, we can merge it with i386 generic
>>>> loader loader/i386/linux.c.
>>>>
>>>> --
>>>> Bean
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>
>>> --
>>> Cros (pxw)
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Cros (pxw)
>
>
>


-- 
Cros (pxw)

--001636e90c32b1345d0467826844
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I posted binaries from grub2 rev 2074 with all modules, for further evaluat=
ion -<br>=A0<a href=3D"http://ubuntuforums.org/showpost.php?p=3D7061606&amp=
;postcount=3D595">http://ubuntuforums.org/showpost.php?p=3D7061606&amp;post=
count=3D595</a><br>
<br>(post #595 grub2074.tar.gz )<br><br><div class=3D"gmail_quote">On Tue, =
Apr 14, 2009 at 9:17 PM, Peter Cros <span dir=3D"ltr">&lt;<a href=3D"mailto=
:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt;</span> wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); m=
argin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hi,<br>SVN rev 2074 should be good for Xserve1,1 and 1,2 according to tests=
 we ran at ubuntu forums.<div><div></div><div class=3D"h5"><br><br><div cla=
ss=3D"gmail_quote">On Tue, Apr 14, 2009 at 6:23 PM, Drew Rosen <span dir=3D=
"ltr">&lt;<a href=3D"mailto:drewsta@mac.com" target=3D"_blank">drewsta@mac.=
com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hi Peter Cros,<br=
>
<br>
If you need anyone to run tests on the Xserve, I have a score of machines t=
hat we want to use on Linux...<div><div></div><div><br>
<br>
<br>
<br>
On Apr 9, 2009, at 7:23 AM, Peter Cros wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Hi,<br>
It will be good to get this resolved and on SVN grub2 so people<br>
(ubuntuforums) can build for Apple efi with the latest &#39;hacks&#39;<br>
(fakebios, loadbios etc) found necessary in testing. Particlarly<br>
Xserve which requires efi boot.<br>
<br>
<br>
On 4/7/09, Bean &lt;<a href=3D"mailto:bean123ch@gmail.com" target=3D"_blank=
">bean123ch@gmail.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Tue, Apr 7, 2009 at 8:37 AM, Yoshinori K. Okuji &lt;<a href=3D"mailto:ok=
uji@enbug.org" target=3D"_blank">okuji@enbug.org</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Tuesday 07 April 2009 01:43:17 Bean wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Sat, Apr 4, 2009 at 8:53 PM, Bean &lt;<a href=3D"mailto:bean123ch@gmail.=
com" target=3D"_blank">bean123ch@gmail.com</a>&gt; wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
On Sat, Apr 4, 2009 at 5:30 PM, Yoshinori K. Okuji &lt;<a href=3D"mailto:ok=
uji@enbug.org" target=3D"_blank">okuji@enbug.org</a>&gt;<br>
</blockquote></blockquote>
wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
I&#39;ve undone r2063, since we&#39;re still discussing how to / not to spl=
it<br>
modules. Bean, you must respect teamwork. If you are unable to follow<br>
such a fundamental rule, I will have to disable your permission.<br>
</blockquote>
<br>
Hi,<br>
<br>
I thought the previous mail is about replacing grub_printf with<br>
grub_dprint, I&#39;m ok with that. This patch has been in mail list for<br>
sometime, it is essential to get a working display in intel macs.<br>
</blockquote>
<br>
Hi,<br>
<br>
How about this patch ? The split is necessary as it introduces new<br>
command loadbios and fakebios that uses the fake_bios_data function,<br>
and it would be ugly to put them all inside linux.c.<br>
</blockquote>
<br>
Do you have any strong reason to make loadbios and fakebios separate? I<br>
think<br>
the overhead is negligible.<br>
</blockquote>
<br>
Hi,<br>
<br>
loadbios and fakebios are sort of like hacks for the efi platform, I<br>
think they shouldn&#39;t be placed in the linux loader. Also, by moving<br>
the platform dependent code out, we can merge it with i386 generic<br>
loader loader/i386/linux.c.<br>
<br>
--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
</blockquote>
<br>
<br>
-- <br>
Cros (pxw)<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br></div></div><font =
color=3D"#888888">-- <br>Cros (pxw)<br><br><br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><b=
r><br>

--001636e90c32b1345d0467826844--


