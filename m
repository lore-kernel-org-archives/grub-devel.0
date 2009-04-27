Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyU1m-00072s-IH
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 12:49:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyU1k-00070y-Cq
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:49:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyU1j-000703-GC
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:49:55 -0400
Received: from [199.232.76.173] (port=40890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyU1j-0006zk-6T
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:49:55 -0400
Received: from ey-out-1920.google.com ([74.125.78.150]:47727)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LyU1i-0000rK-I4
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:49:54 -0400
Received: by ey-out-1920.google.com with SMTP id 13so12541eye.24
	for <grub-devel@gnu.org>; Mon, 27 Apr 2009 09:49:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=LiX4GaW0F/XBJxW632jwzI4PGkACFQagr1JIb07dhyI=;
	b=OJv72vxH3Jv1O7uwvh7y10XDNvVkt0wLHoS+3H7pgIEzsGGwMVyKqFHh1nIrgcv5Xb
	7mzbcn4dETvY59GMHFFkJOSRGRCoAjQ/fftdowS3+fW5+qGbZPi4BVNrp/9qPrIU/v2c
	cgqn6bM94iK4elX8mfWJx+GZTCDUj73eZtCGM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=IGBi3DrWliC9Rnn0AFsCQ4MpzOnFsMrbaINklJBkQXYnGlfU0Q4et89HotEV3vrKON
	OXabfS8Ico1alVrw3cEgEURz0+9Dx2I84+e77Ic5CPlV6mXJoNaEes/TrNvw2cjzbaGC
	WQinGju72RqSBDpZc2pE3N7sPohtIK8rWnX2U=
MIME-Version: 1.0
Received: by 10.210.82.13 with SMTP id f13mr3892711ebb.29.1240850993605; Mon, 
	27 Apr 2009 09:49:53 -0700 (PDT)
In-Reply-To: <d7ead6de0904260738i62040226m9a1f698d04963e22@mail.gmail.com>
References: <49DFDAB7.1080009@gmail.com> <49E0BAC7.2030503@gmail.com>
	<49E2228B.7040600@gmail.com> <200904142342.52968.okuji@enbug.org>
	<49E5998C.7030200@gmail.com> <49E59D8D.7050500@verizon.net>
	<d7ead6de0904260738i62040226m9a1f698d04963e22@mail.gmail.com>
Date: Mon, 27 Apr 2009 18:49:53 +0200
Message-ID: <d7ead6de0904270949s1feda393le6eca398f56eb59a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c17b4b171fe04688c227b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Preboot support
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
X-List-Received-Date: Mon, 27 Apr 2009 16:49:56 -0000

--0015174c17b4b171fe04688c227b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Commited

On Sun, Apr 26, 2009 at 4:38 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Warning fixed in the patch. If nobody objects I commit it tomorrow
>
>
> On Wed, Apr 15, 2009 at 10:40 AM, John Stanley <jpsinthemix@verizon.net>wrote:
>
>> The way it looks to me is that preboot_func is the function to be executed
>>  a preboot time, whereas preboot_rest_func is a cleanup function to be
>> called to "restore" things to the pre-preboot_func state. Something like
>> this anyway.. its not yet real clear to me either.
>>
>> phcoder wrote:
>>
>>> Yoshinori K. Okuji wrote:
>>>
>>>  - I don't understand how preboot_func and preboot_rest_func are
>>>> different. At least, not obvious. Can you elaborate on them?
>>>>
>>> preboot_rest_func is a function which should undo any action taken by
>>> preboot_func. It's used if either loader aborts due to an error or returns
>>> (which is possible on some platforms)
>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>> ------------------------------------------------------------------------
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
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
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c17b4b171fe04688c227b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Commited<br><br><div class=3D"gmail_quote">On Sun, Apr 26, 2009 at 4:38 PM,=
 Vladimir &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Warning fixed in the patch. If nobody objects I commit it tomorrow<div><div=
></div><div class=3D"h5"><br><br><div class=3D"gmail_quote">On Wed, Apr 15,=
 2009 at 10:40 AM, John Stanley <span dir=3D"ltr">&lt;<a href=3D"mailto:jps=
inthemix@verizon.net" target=3D"_blank">jpsinthemix@verizon.net</a>&gt;</sp=
an> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">The way it looks =
to me is that preboot_func is the function to be executed =A0a preboot time=
, whereas preboot_rest_func is a cleanup function to be called to &quot;res=
tore&quot; things to the pre-preboot_func state. Something like this anyway=
.. its not yet real clear to me either.<br>


<br>
phcoder wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div><div></div><=
div>
Yoshinori K. Okuji wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
- I don&#39;t understand how preboot_func and preboot_rest_func are differe=
nt. At least, not obvious. Can you elaborate on them?<br>
</blockquote>
preboot_rest_func is a function which should undo any action taken by prebo=
ot_func. It&#39;s used if either loader aborts due to an error or returns (=
which is possible on some platforms)<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>
<br>
<br></div></div>
------------------------------------------------------------------------<di=
v><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></blockquote><div><div></div><div>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br></div></div><font =
color=3D"#888888">-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<b=
r>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174c17b4b171fe04688c227b--


