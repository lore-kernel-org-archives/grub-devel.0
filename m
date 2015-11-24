Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1KW2-0005t2-IE
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2015 15:48:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38482)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1KVy-0005ls-BJ
	for grub-devel@gnu.org; Tue, 24 Nov 2015 15:48:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1KVu-0007tF-9L
	for grub-devel@gnu.org; Tue, 24 Nov 2015 15:48:38 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:34723)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1a1KVu-0007sb-1v
	for grub-devel@gnu.org; Tue, 24 Nov 2015 15:48:34 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id tAOKmV3m011667
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 24 Nov 2015 20:48:31 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id tAOKmUgM032567
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Tue, 24 Nov 2015 20:48:31 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id tAOKmUNr032445
	for <grub-devel@gnu.org>; Tue, 24 Nov 2015 20:48:30 GMT
Received: from [192.168.2.112] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 24 Nov 2015 12:48:30 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-734BB423-E2E2-4B73-98B2-257C3F121A60
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
Subject: Re: Grub get and set efi variables
Message-Id: <B9ECE850-68C5-4557-92AD-27D1CB7B7D4D@oracle.com>
Date: Tue, 24 Nov 2015 12:48:28 -0800
References: <CAA0a8nXjwS-uRZnTsVL4_-k_N=_USkJ+_19SJrv8Wic6HdmWvg@mail.gmail.com>
	<CAKCeAn8DGnLv41=06=mQ7kA0wp=E7_nRWKq9TK7Hf16PB4M_iA@mail.gmail.com>
	<CAA0a8nUtS1TQBPpY2qaRfz3KmrwSFWZJDCWBCu9rAXn424E4oQ@mail.gmail.com>
	<563999B9.7020108@gmail.com>
	<CAKCeAn-6deosYohUDGnwR6JimC7YWhOzFJi=ovyJ=14GJn2QeA@mail.gmail.com>
	<CALrw=nFgzf9Ymbrm2S7LHy2R_2h+xP2X8pibc9CjGZ=VSnd+fw@mail.gmail.com>
	<5643845E.9060204@gmail.com>
	<CALrw=nHa3ZHLeeNd0FzYRAqFDLgD8_R0GQsspTnB-CFHjdDNMQ@mail.gmail.com>
	<CALrw=nE39PP7D1N-E=FceMdKy7K7Z=kfgG2Trcfjg-CQw6DP5A@mail.gmail.com>
	<5646B275.5040707@gmail.com>
	<CAA0a8nVMzL8MU9bKOs1GBvJ2d4SDf0gA30rQRrfn_ntdK1Rxbw@mail.gmail.com>
In-Reply-To: <CAA0a8nVMzL8MU9bKOs1GBvJ2d4SDf0gA30rQRrfn_ntdK1Rxbw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (13B143)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 24 Nov 2015 20:48:39 -0000


--Apple-Mail-734BB423-E2E2-4B73-98B2-257C3F121A60
Content-Type: text/plain;
	charset=koi8-r
Content-Transfer-Encoding: quoted-printable

That sounds like a firmware implementation bug, unfortunately.  I've seen it=
 be hit or miss setting boot service only variables on some platforms. =20

   --S

> On Nov 24, 2015, at 11:23 AM, Mat Troi <mattroisang@gmail.com> wrote:
>=20
> For a specific project implementation, I need to be able to write and read=
 one EFI variable during boot only.  So I have written a grub command to do j=
ust that.  But the issue is with setting these attributes to the variable (G=
RUB_EFI_VARIABLE_NON_VOLATILE, GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS), I am n=
ot able to modify it during boot on some platform.  Since this is so specifi=
c, I am wondering if anyone has seen similar issue?
>=20
>> On Fri, Nov 13, 2015 at 8:03 PM, Andrei Borzenkov <arvidjaar@gmail.com> w=
rote:
>> 13.11.2015 22:42, Ignat Korchagin =D0=C9=DB=C5=D4:
>>>>>> +static enum efi_var_type
>>>>>> +parse_efi_var_type (const char *type)
>>>>>> +{
>>>>>> +  if (!grub_strncmp (type, "string", sizeof("string")))
>>>>>> +    return EFI_VAR_STRING;
>>>>>> +
>>>>>=20
>>>>>=20
>>>>> I think this should be "ascii" or "utf8". "string" is too ambiguous in=
 UEFI
>>>>> environment, it can also mean sequence of UCS-2 characters.
>>>> I'm still not sure how exactly GRUB + UEFI interprets "raw buffers"
>>>> when printing. Maybe, to avoid confusion, it might be better to
>>>> completely remove this option. Basically, you do not want to interpret
>>>> raw buffers as strings. For best compatibility "hex" mode should be
>>>> promoted, I guess. What do you think?
>>> Checked again the UEFI spec. For globally defined variables which are
>>> strings they specify ASCII. So if we leave this option, ascii is the
>>> best name.
>>=20
>> What about
>>=20
>>   - ascii - print ASCII characters verbatim, escape non-ASCII in usual wa=
y (similar to "od -c")
>>=20
>>   - raw - simply put raw variable without any interpretation.
>>=20
>> This is better aligned with argument describing output formatting rather t=
han attempting to "type" variable.
>>=20
>> Alternative (or in addition to) ascii - dump which prints usual pretty he=
x dump of content (hexdump -C). This is handy to interactively look at varia=
ble content.
>>=20
>> Or, and change name from --type to --format :)
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-734BB423-E2E2-4B73-98B2-257C3F121A60
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; charset=3D=
utf-8"></head><body dir=3D"auto"><div></div><div>That sounds like a firmware=
 implementation bug, unfortunately. &nbsp;I've seen it be hit or miss settin=
g boot service only variables on some platforms. &nbsp;</div><div><br></div>=
<div>&nbsp; &nbsp;--S</div><div><br>On Nov 24, 2015, at 11:23 AM, Mat Troi &=
lt;<a href=3D"mailto:mattroisang@gmail.com">mattroisang@gmail.com</a>&gt; wr=
ote:<br><br></div><blockquote type=3D"cite"><div><div dir=3D"ltr">For a spec=
ific project implementation, I need to be able to write and read one EFI var=
iable during boot only.&nbsp; So I have written a grub command to do just th=
at.&nbsp; But the issue is with setting these attributes to the variable (GR=
UB_EFI_VARIABLE_NON_VOLATILE,
    GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS), I am not able to modify it during=
 boot on some platform.&nbsp; Since this is so specific, I am wondering if a=
nyone has seen similar issue? </div><div class=3D"gmail_extra"><br><div clas=
s=3D"gmail_quote">On Fri, Nov 13, 2015 at 8:03 PM, Andrei Borzenkov <span di=
r=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvid=
jaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">13.11.=
2015 22:42, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D""=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+static enum efi_var_type<br>
+parse_efi_var_type (const char *type)<br>
+{<br>
+&nbsp; if (!grub_strncmp (type, "string", sizeof("string")))<br>
+&nbsp; &nbsp; return EFI_VAR_STRING;<br>
+<br>
</blockquote>
<br>
<br>
I think this should be "ascii" or "utf8". "string" is too ambiguous in UEFI<=
br>
environment, it can also mean sequence of UCS-2 characters.<br>
</blockquote></span>
I'm still not sure how exactly GRUB + UEFI interprets "raw buffers"<br>
when printing. Maybe, to avoid confusion, it might be better to<br>
completely remove this option. Basically, you do not want to interpret<br>
raw buffers as strings. For best compatibility "hex" mode should be<br>
promoted, I guess. What do you think?<br>
</blockquote>
Checked again the UEFI spec. For globally defined variables which are<br>
strings they specify ASCII. So if we leave this option, ascii is the<br>
best name.<br>
<br>
</blockquote>
<br>
What about<br>
<br>
&nbsp; - ascii - print ASCII characters verbatim, escape non-ASCII in usual w=
ay (similar to "od -c")<br>
<br>
&nbsp; - raw - simply put raw variable without any interpretation.<br>
<br>
This is better aligned with argument describing output formatting rather tha=
n attempting to "type" variable.<br>
<br>
Alternative (or in addition to) ascii - dump which prints usual pretty hex d=
ump of content (hexdump -C). This is handy to interactively look at variable=
 content.<br>
<br>
Or, and change name from --type to --format :)<div class=3D"HOEnZb"><div cla=
ss=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org</=
a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefer=
rer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br>
</div></div></blockquote></div><br></div>
</div></blockquote><blockquote type=3D"cite"><div><span>____________________=
___________________________</span><br><span>Grub-devel mailing list</span><b=
r><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><=
br><span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https=
://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquot=
e></body></html>=

--Apple-Mail-734BB423-E2E2-4B73-98B2-257C3F121A60--

