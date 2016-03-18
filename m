Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agr7M-0002oE-0I
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 05:54:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agr7J-0002kS-C4
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:54:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agr7I-0007cf-7B
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:54:49 -0400
Received: from mail-ig0-x229.google.com ([2607:f8b0:4001:c05::229]:35270)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agr7I-0007cb-1C
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:54:48 -0400
Received: by mail-ig0-x229.google.com with SMTP id vf5so17963268igb.0
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 02:54:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=fKzhgtIU2UI/aCu0vP3iL+sEK3CN3jTppWxEsPW+oek=;
	b=jKIBvVwxWtJ5pdkOqx5yoDEMGCKNWHOR3b+4/L9Nvh5hZgjBWER4o45h+P9PxLNMR0
	P6SOdCM/S2k3ZnxsaEhQ5pWnfAvy3UCz7xn3AKaJr490kNv6UCPpKXf2LWBNgrwnfhpD
	cE1NFkOCA6wU1N8BMFAa9lnn5tbnN/EztFjWBdQ+dZCyko/rldZPiiD5sTHG3skdboWC
	dJ1kDyDaaXtLE1PMS1bbZeYN6PIvoxKRSGPFrlie/zzrHr3y0iupBKb4kiHcQ2hHKhXU
	jKmGLpzanwGEfxOCGGdUD2xB1+Nt0XpJnvGycOqMvhZWAyx01gUhmO5N8mUEDNj5xDEM
	kDzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=fKzhgtIU2UI/aCu0vP3iL+sEK3CN3jTppWxEsPW+oek=;
	b=IcRk2qKhnQxuhFRV0v3VlNJu7KEder8YRIQ1lohhMTh/pWHdsomza9DbrSeL9iDMov
	Sd1rXKaRMXFZ/eoOMB2C1KxBlJlFCHu0304aahKo01Krgvn+JH1Whn5NDuEOkumk3nsj
	wuZuJiN8zrWoUMD3vDI+0dMqe2uzkZ303J9NhhA1HEZdTpb+rSw5d4A2wNRsZMKcGodN
	phu3dqIU0S8/n4GfV4IyQrH01i5YIWBrzdq2WexLYKFCxPfVTDivaGI5RjDMXrRpk49+
	t5f5Yh5S9IjoF7kU4cB/RWIKeTHy68ttzxNbhbvJAVW3RbqNqf3VIewGbUfJ+VnAYUA/
	PiiA==
X-Gm-Message-State: AD7BkJKf9rXapXEOccokdhJUxrA/6X5MtdX843X8MoeVtwKu1vM72k0BqAryld7HDd9etBLh/AO/xAb+asM+Sw==
MIME-Version: 1.0
X-Received: by 10.50.147.34 with SMTP id th2mr12030686igb.27.1458294887377;
	Fri, 18 Mar 2016 02:54:47 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Fri, 18 Mar 2016 02:54:47 -0700 (PDT)
In-Reply-To: <56EBCF3E.3000104@oracle.com>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
	<CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
	<56EBCF3E.3000104@oracle.com>
Date: Fri, 18 Mar 2016 12:54:47 +0300
Message-ID: <CAA91j0VLQF_XVVL2krKxxqF+T42HMNSDBSNTy_dA0z3ZAQsdcQ@mail.gmail.com>
Subject: Re: sparc64 network autoconfiguration
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::229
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
X-List-Received-Date: Fri, 18 Mar 2016 09:54:50 -0000

On Fri, Mar 18, 2016 at 12:49 PM, Stanislav Kholmanskikh
<stanislav.kholmanskikh@oracle.com> wrote:
> Hi!
>
>
> On 03/18/2016 11:30 AM, Andrei Borzenkov wrote:
>>
>> On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>>
>>>
>>>
>>> Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a
>>> =C3=A9crit :
>>>>
>>>>
>>>> Documentation says
>>>>
>>>> On sparc64 GRUB is unable to determine which server it was booted from=
.
>>>>
>>>> Could someone clarify what it means here? sparc64 is ieee1275 that
>>>> supports auto configuration for network boot - at least, it has code
>>>> to do it. So far the only platform where it is not possible seems to
>>>> be uboot (which is also missing from Platform limitations section).
>>>
>>>
>>> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on.
>>> Moreover
>>> sparc64 doesn't support booting via dhcp and works thorough rarp instea=
d
>>
>>
>>
>> Strictly speaking they boot via bootparams protocol, RARP is used for
>> initial IP auto-configuration. Sun/Oracle servers support DHCP boot
>> for quite some time; actually it is mandatory for Solaris 11 AI
>> (automated installer). I am not sure whether they export this
>> information in OBP though.
>>
>> Someone from Oracle listening here?
>
>
> I can't say for Oracle HW in general, but on T4, T5, T7 machines booting =
via
> DHCP/TFTP is supported, for example via 'boot net:dhcp'.
>

Sure, but is content of DHCP ACK available to GRUB (see
grub-core/net/drivers/ieee1275/ofnet.c:grub_ieee1275_net_config_real())
- i.e. can GRUB do autoconfiguration of network interface used to load
it based on information from firmware?


> In our group we do load grub2 via dhcp/tftp. There were some issues, but =
in
> general this scheme works fine. I hope patches for these issues will be s=
ent
> here soon.
>
> Thanks.
>
>
>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

