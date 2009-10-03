Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mu6Qw-0000EQ-Pp
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2009 11:22:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mu6Qu-0000EE-CY
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:22:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mu6Qr-0000DT-OL
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:22:02 -0400
Received: from [199.232.76.173] (port=51983 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mu6Qr-0000DL-Ll
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:22:01 -0400
Received: from mx20.gnu.org ([199.232.41.8]:25381)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1Mu6Qr-0007ce-7M
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:22:01 -0400
Received: from fg-out-1718.google.com ([72.14.220.159])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mu6Qp-0006BN-HP
	for grub-devel@gnu.org; Sat, 03 Oct 2009 11:21:59 -0400
Received: by fg-out-1718.google.com with SMTP id e21so123746fga.12
	for <grub-devel@gnu.org>; Sat, 03 Oct 2009 08:21:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=PNAvk/1OFcoYLHZOQhkB1Knex9HGr5s7C+ZQVWapR+w=;
	b=LjK1aO2H9arUvLboVEpv5UWTJqwIf5L2na2m7lzXr8ahzvhdiyFWXAQc3ZK4e6P4mX
	Uvg1d2AU1DqVr/gjFICWeUSKRJN0RkewkfaWPQm/G7N/rt+qcFD+P97wOADnJTlQw7d3
	PyKKtALGCz07//TLx7sH4t49nFwXk47EpMCd8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=wC9MTxJrWE1T364RMRPlAQqVOjR7PHzBf781QrxhkhP97N93iES67CvIHS+GelDDP6
	Ql/Mvoc1w+hKBn9iuXfvqxgGers1PvBYBBVxKcb0LHpN9Vb+z/dNBY17sNlh8iAlAn01
	dwpC/hNqefBZC6R3ti+DFLr6/qvq/N1Kgj8OQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.17 with SMTP id d17mr3345528fgh.46.1254583317539; Sat, 
	03 Oct 2009 08:21:57 -0700 (PDT)
In-Reply-To: <4AC74850.809@gmail.com>
References: <20090927180451.GA23688@titan> <20091002205346.GB19103@thorin>
	<4AC6780E.1040503@gmail.com>
	<a5d587fb0910021601l54c3c637r62d39405c6ebcf01@mail.gmail.com>
	<4AC74850.809@gmail.com>
Date: Sat, 3 Oct 2009 17:21:57 +0200
X-Google-Sender-Auth: 7506d86718dd7abe
Message-ID: <a5d587fb0910030821q9938a83k3b3cf48178455171@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Support for howmany option in grub2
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
X-List-Received-Date: Sat, 03 Oct 2009 15:22:05 -0000

2009/10/3 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> Michal Suchanek wrote:
>> 2009/10/3 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>
>>> Robert Millan wrote:
>>>
>>>> On Sun, Sep 27, 2009 at 08:04:51PM +0200, jezz@hkfree.org wrote:
>>>>
>>>>
>>>>> Hello,
>>>>> I am using Debian GNU/Linux as my primary system. As a loader I am us=
ing GRUB.
>>>>> Actually I have upgraded to GRUB2. I don't know, if it was feature of=
 original
>>>>> (legacy) GRUB or it was functionality provided by debian scripts (upd=
ate-grub),
>>>>> for generating menu.lst. There was feature - howmany. This option spe=
cifies
>>>>> number of kernels, that user wants to have in boot menu. Script, that=
 modifies
>>>>> menu.lst, use this variable. I like this feature, because I have usua=
lly more
>>>>> kernels, but I want to see only last two versions in GRUB menu. I hav=
e created
>>>>> patch, that add support for this to /etc/grub.d/10_linux. I have crea=
ted this
>>>>> patch against version shipped with Debian (1.97~beta3-1) - I don't kn=
ow if
>>>>> there are some Debian specific modifications. Also there should be va=
riable
>>>>> GRUB_HOW_MANY propagated from /etc/default/grub (my patch don't do
>>>>> this).
>>>>> Kernel and it's rescue variant is counted as one kernel.
>>>>>
>>>>> I have already reported this bug to Debian BTS:
>>>>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D548600
>>>>>
>>>>>
>>>> Does anyone else think we want an option for this? =C2=A0It seems like=
 "feature
>>>> creep".
>>>>
>>>>
>>>>
>>> Many kernels encumber view and may make menu difficult to navigate (I
>>> have to scroll through a lot of linux kernels before I get to FreeBSD).
>>> But choosing kernels would involve heuristics which are likely to fail
>>> if e.g. user is in the middle of git bisect
>>> But the core issue is a bad menu organisation. I think we need two-leve=
l
>>> menu. It seems Bean is already working on issue but I haven't followed
>>> that thread closely
>>>
>>>
>>
>> I guess it should be possible one way or another once the new menu
>> system is ready.
>>
>> It should be possible to sort the non-linux extra boot options into a
>> separate list and thus make them easier to reach, for example.
>>
>>
> I would prefer two level OS/kernel choice. E.g. I first choose that I
> want linux from hdX,Y and then I choose the exact kernel. Perhaps normal

Typically (hdX,Y) is not what people are familiar with so I would
avoid showing that in the menu altogether.

Also note that grub is typically installed by a particular
distribution and the scripts only know how to add kernels for the
distribution or loaders for additional OSes as per OS prober.

> keypress enter in first-level menu would boot most recent kernel and

Often the menu is hidden completely if no choice of kernels is desired
by default.

> e.g. hitting F6 will offer kernel choice

I think hitting enter twice is not too much of a burden compared to
searching for F6.

However, we will need multiple "default" kernels if multiple kernel
lists are available.

Thanks

Michal


