Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agsX8-0007pH-JN
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 07:25:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agsX0-0007hn-Qa
	for grub-devel@gnu.org; Fri, 18 Mar 2016 07:25:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agsWz-0007Mv-Jm
	for grub-devel@gnu.org; Fri, 18 Mar 2016 07:25:26 -0400
Received: from mail-ig0-x236.google.com ([2607:f8b0:4001:c05::236]:34243)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agsWz-0007Mr-F4
	for grub-devel@gnu.org; Fri, 18 Mar 2016 07:25:25 -0400
Received: by mail-ig0-x236.google.com with SMTP id av4so36306028igc.1
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 04:25:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=jqV4ZL4WeKneZ4e8ezzPcpfvT83KpbVYIP6NLHh4Vuk=;
	b=cWbvtLAV2eM6CipHrdP/mN62vw97kZE0L/ly0qLDQ8Fwehgxy9ggVxrLCyHmogN6xq
	C0EP20S2Ptm5nZwZgYztgPBkNQSNtqomHDssdastCP0oz0X10GYQ9+WkdZWKNBU36fsA
	H/Po719k8IfgUcM9EkGl47k9BNRdMX8bRNzDfkc041XPQbx+AEsKYY/S5D/kBqCBIwsM
	fqC+liXEN+KETHrfRCVq1IVYQAp7hQk2tX8FmaG1jIQifcIq5zAtSzNftVWmoDbOZvGP
	eRFLtEnVP0/V3cOYbiARdV8CEKD3/zJ5yPwx5EqCrY94VPgLuVJPvYIyGS5cwJfllfCo
	AjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=jqV4ZL4WeKneZ4e8ezzPcpfvT83KpbVYIP6NLHh4Vuk=;
	b=kMThCv5kaOy+M2yafxhlD2rSwsgMPMtWYcwaeYkOh2KKpjCJVAAHBCely7gveEawqP
	F+/KDR5zYWRSZDU6pjQ/NX5Bpt6XfLoj8weDqVdpegce5X6Haon+4H/klqhbmmeTLOwd
	PapOZD4cUmU5a5pipVVv9ge7xLDoDwO3I6Phi2dhGLGc16zC1L11JJKVhrPeH7Fh5Ov5
	G+u438jiZSZjebN4xT85qd/kKa7+V1Q0BElt8giILjRSwj3E8AynKfz23MllZLeTr5eX
	97LuzifBHMj6L5Rriey8zv6pBK13PGwG6y5mVScWHwR080E4zATQ3V4B8xchBvMFi64k
	x75g==
X-Gm-Message-State: AD7BkJKvt9zdYe5IzGzrhu5VdoZwJXMHi+rNw8py1GMHnPwmpdMrYu+GMkUIDlbhDTooBXPCuKhDr59prETSZQ==
MIME-Version: 1.0
X-Received: by 10.50.155.107 with SMTP id vv11mr36267314igb.82.1458300325017; 
	Fri, 18 Mar 2016 04:25:25 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Fri, 18 Mar 2016 04:25:24 -0700 (PDT)
In-Reply-To: <EBE0D03A-663B-4448-B9A2-D403587130B5@me.com>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
	<CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
	<56EBCF3E.3000104@oracle.com>
	<CAA91j0VLQF_XVVL2krKxxqF+T42HMNSDBSNTy_dA0z3ZAQsdcQ@mail.gmail.com>
	<EBE0D03A-663B-4448-B9A2-D403587130B5@me.com>
Date: Fri, 18 Mar 2016 14:25:24 +0300
Message-ID: <CAA91j0UcX-3GsSHBnzw5-mL-EVgG9Am7mJoWTP898EMfD35D6w@mail.gmail.com>
Subject: Re: sparc64 network autoconfiguration
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::236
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
X-List-Received-Date: Fri, 18 Mar 2016 11:25:32 -0000

On Fri, Mar 18, 2016 at 1:14 PM, Toomas Soome <tsoome@me.com> wrote:
>
>> On 18. m=C3=A4rts 2016, at 11:54, Andrei Borzenkov <arvidjaar@gmail.com>=
 wrote:
>>
>> On Fri, Mar 18, 2016 at 12:49 PM, Stanislav Kholmanskikh
>> <stanislav.kholmanskikh@oracle.com> wrote:
>>> Hi!
>>>
>>>
>>> On 03/18/2016 11:30 AM, Andrei Borzenkov wrote:
>>>>
>>>> On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
>>>> <phcoder@gmail.com> wrote:
>>>>>
>>>>>
>>>>>
>>>>> Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a
>>>>> =C3=A9crit :
>>>>>>
>>>>>>
>>>>>> Documentation says
>>>>>>
>>>>>> On sparc64 GRUB is unable to determine which server it was booted fr=
om.
>>>>>>
>>>>>> Could someone clarify what it means here? sparc64 is ieee1275 that
>>>>>> supports auto configuration for network boot - at least, it has code
>>>>>> to do it. So far the only platform where it is not possible seems to
>>>>>> be uboot (which is also missing from Platform limitations section).
>>>>>
>>>>>
>>>>> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on.
>>>>> Moreover
>>>>> sparc64 doesn't support booting via dhcp and works thorough rarp inst=
ead
>>>>
>>>>
>>>>
>>>> Strictly speaking they boot via bootparams protocol, RARP is used for
>>>> initial IP auto-configuration. Sun/Oracle servers support DHCP boot
>>>> for quite some time; actually it is mandatory for Solaris 11 AI
>>>> (automated installer). I am not sure whether they export this
>>>> information in OBP though.
>>>>
>>>> Someone from Oracle listening here?
>>>
>>>
>>> I can't say for Oracle HW in general, but on T4, T5, T7 machines bootin=
g via
>>> DHCP/TFTP is supported, for example via 'boot net:dhcp'.
>>>
>>
>> Sure, but is content of DHCP ACK available to GRUB (see
>> grub-core/net/drivers/ieee1275/ofnet.c:grub_ieee1275_net_config_real())
>> - i.e. can GRUB do autoconfiguration of network interface used to load
>> it based on information from firmware?
>>
>
> the ack is saved in /chosen-bootreply in forth code. (google /chosen-boot=
reply openboot does some hints in openboot source in coreboot.org).
>

We are currently looking for the following properties on /chosen/bootpath

bootp_response_properties[] =3D
  {
    { .name =3D "bootp-response", .offset =3D 0},
    { .name =3D "dhcp-response", .offset =3D 0},
    { .name =3D "bootpreply-packet", .offset =3D 0x2a},
  };


As I understand this does not cover sparc, it need additional code to
parse different node, right?

