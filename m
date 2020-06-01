Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfqHv-0001zl-5a
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 15:39:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48946)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jfqHt-0001zH-1i
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:39:57 -0400
Received: from mail-pf1-x441.google.com ([2607:f8b0:4864:20::441]:37099)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jfqHr-00033i-IF
 for grub-devel@gnu.org; Mon, 01 Jun 2020 15:39:56 -0400
Received: by mail-pf1-x441.google.com with SMTP id a4so3939354pfo.4
 for <grub-devel@gnu.org>; Mon, 01 Jun 2020 12:39:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amacapital-net.20150623.gappssmtp.com; s=20150623;
 h=content-transfer-encoding:from:mime-version:subject:date:message-id
 :references:cc:in-reply-to:to;
 bh=uhiHHIxjB/bjQ93YSD/lAs3/au9BCMqjzPLjbXnYLRY=;
 b=si1BWPtnq1T2kQOmc+tCiCLJCHrzl1/xb2TbMtECfkjWeMnAOh1GSlwdlcxOVrpq05
 ugVzD2y04MXMbLDlqVSr9YqwZmtz3X6aJWw03zLnjgdVpNIGAgbmjhBYTZase73V4HTL
 Rr3NAIas3jMVjFtAItzvNQdYUN2aYufgQZDFmAvbNogvlBkUblzpqVPcz1PlyHFdvjbX
 vT5Ip1fSHJodwvw4XT4GFaBWGVRyrdT7+1wMBo8Mo3ca2eo+3m2r/VsOs0ULOr2NHnff
 OshOLtdcUOys3fibGcC6sm5utjEeB6TNevUAaJWFC8+ReGY22hB3ldSFP7AZPod4y5TZ
 WhHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:content-transfer-encoding:from:mime-version
 :subject:date:message-id:references:cc:in-reply-to:to;
 bh=uhiHHIxjB/bjQ93YSD/lAs3/au9BCMqjzPLjbXnYLRY=;
 b=K7MnB/H2XAsarf2tsfFhiIAicUpm0+CAjmEPS3k2s1STf6jraCfFOtsqQanB97TNNQ
 FjL+aah57VdQBINiLZgwdxhZIM0I4NYGbk0yQZgLStgLxxZxZqgaqzbXX55YPJ3rG4eW
 ffq7TeFSLUCcl3YXtQi6+mm+EjNinuRwZiKoFbpvhDDTDPE6lURqdeIHFyzhfkX5kvkT
 bID3yWgTPc9DIPtrI6MYLuVHDTjpCiqH8IYy4KPVU1b7pWVbt3XKvOHkMybQCnBSbQHE
 eGfdP4dnfOu6wf2w177Zqsuk45D5a/ghDl3Te4EH9t/L6UZfiVpaJsjg+6UuAHS7nzzY
 Xfrg==
X-Gm-Message-State: AOAM530gvhOG2CgkRiPLUKNOraWveLWWjKciJfdJFBqj+wFW4Sza3ZVs
 qEcsWF7C8VLoOJJ9k11omBMvTw==
X-Google-Smtp-Source: ABdhPJz7ntRFBVsI4R4lQUKhrZSwPoyIC3XgZ4XGGZM/gnY0irtlLyngYupTQFBd8yqnMmVfpxL/OQ==
X-Received: by 2002:aa7:8084:: with SMTP id v4mr22449750pff.211.1591040393283; 
 Mon, 01 Jun 2020 12:39:53 -0700 (PDT)
Received: from ?IPv6:2601:646:c200:1ef2:4c36:c319:254d:f36c?
 ([2601:646:c200:1ef2:4c36:c319:254d:f36c])
 by smtp.gmail.com with ESMTPSA id z140sm210921pfc.135.2020.06.01.12.39.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 01 Jun 2020 12:39:52 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
Mime-Version: 1.0 (1.0)
Subject: Re: [GRUB PATCH RFC 00/18] i386: Intel TXT secure launcher
Date: Mon, 1 Jun 2020 12:39:50 -0700
Message-Id: <120CC5EB-297D-46C4-91FC-E9D6E5B88C18@amacapital.net>
References: <8c82e8e4-d6bb-7cba-dd32-378dd1c30f3e@apertussolutions.com>
Cc: Andy Lutomirski <luto@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>, grub-devel@gnu.org,
 LKML <linux-kernel@vger.kernel.org>, trenchboot-devel@googlegroups.com,
 X86 ML <x86@kernel.org>, alexander.burmashev@oracle.com,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Ard Biesheuvel <ard.biesheuvel@linaro.org>, eric.snowberg@oracle.com,
 javierm@redhat.com, kanth.ghatraju@oracle.com,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, krystian.hebel@3mdeb.com,
 michal.zygowski@3mdeb.com, Matthew Garrett <mjg59@google.com>,
 phcoder@gmail.com, piotr.krol@3mdeb.com, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>
In-Reply-To: <8c82e8e4-d6bb-7cba-dd32-378dd1c30f3e@apertussolutions.com>
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
X-Mailer: iPhone Mail (17E262)
Received-SPF: pass client-ip=2607:f8b0:4864:20::441;
 envelope-from=luto@amacapital.net; helo=mail-pf1-x441.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Jun 2020 19:39:57 -0000


> On Jun 1, 2020, at 10:56 AM, Daniel P. Smith <dpsmith@apertussolutions.com=
> wrote:
>=20
> =EF=BB=BFOn 6/1/20 12:51 PM, Andy Lutomirski wrote:
>>> On Mon, Jun 1, 2020 at 8:33 AM Daniel P. Smith
>>> <dpsmith@apertussolutions.com> wrote:
>>>=20
>>> On 5/7/20 7:06 AM, Daniel Kiper wrote:
>>>> Hi =C5=81ukasz,
>>>>=20
>>>> On Tue, May 05, 2020 at 04:38:02PM +0200, Lukasz Hawrylko wrote:
>>>>>> On Tue, 2020-05-05 at 01:21 +0200, Daniel Kiper wrote:
>>>=20
>>> ...
>>>=20
>>>>> In OS-MLE table there is a buffer for TPM event log, however I see tha=
t
>>>>> you are not using it, but instead allocate space somewhere in the
>>>>=20
>>>> I think that this part requires more discussion. In my opinion we shoul=
d
>>>> have this region dynamically allocated because it gives us more flexibi=
lity.
>>>> Of course there is a question about the size of this buffer too. I am
>>>> not sure about that because I have not checked yet how many log entries=

>>>> are created by the SINIT ACM. Though probably it should not be large...=

>>>>=20
>>>>> memory. I am just wondering if, from security perspective, it will be
>>>>> better to use memory from TXT heap for event log, like we do in TBOOT.=

>>>>=20
>>>> Appendix F, TPM Event Log, has following sentence: There are no
>>>> requirements for event log to be in DMA protected memory =E2=80=93 SINI=
T will
>>>> not enforce it.
>>>>=20
>>>> I was thinking about it and it seems to me that the TPM event log does
>>>> not require any special protections. Any changes in it can be quickly
>>>> detected by comparing hashes with the TPM PCRs. Does not it?
>>>>=20
>>>=20
>>> I think it would be beneficial to consider the following in deciding
>>> where the log is placed. There are two areas of attack/manipulation that=

>>> need to be considered. The first area is the log contents itself, which
>>> as Daniel has pointed out, the log contents do not really need to be
>>> protected from tampering as that would/should be detected during
>>> verification by the attestor. The second area that we need to consider
>>> is the log descriptors themselves. If these are in an area that can be
>>> manipulated, it is an opportunity for an attacker to attempt to
>>> influence the ACM's execution. For a little perspective, the ACM
>>> executes from CRAM to take the most possible precaution to ensure that
>>> it cannot be tampered with during execution. This is very important
>>> since it runs a CPU mode (ACM Mode) that I would consider to be higher
>>> (or lower depending on how you view it) than SMM. As a result, the txt
>>> heap is also included in what is mapped into CRAM. If the event log is
>>> place in the heap, this ensures that the ACM is not using memory outside=

>>> of CRAM during execution. Now as Daniel has pointed out, the down side
>>> to this is that it greatly restricts the log size and can only be
>>> managed by a combination of limiting the number of events and
>>> restricting what content is carried in the event data field.
>>=20
>> Can you clarify what the actual flow of control is?  If I had to guess, i=
t's:
>>=20
>> GRUB (or other bootloader) writes log.
>>=20
>> GRUB transfers control to the ACM.  At this point, GRUB is done
>> running and GRUB code will not run again.
>>=20
>> ACM validates system configuration and updates TPM state using magic
>> privileged TPM access.
>>=20
>> ACM transfers control to the shiny new Linux secure launch entry point
>>=20
>> Maybe this is right, and maybe this is wrong.  But I have some
>> questions about this whole setup.  Is the ACM code going to inspect
>> this log at all?  If so, why?  Who supplies the ACM code?  If the ACM
>> can be attacked by putting its inputs (e.g. this log) in the wrong
>> place in memory, why should this be considered anything other than a
>> bug in the ACM?
>=20
> There is a lot behind that, so to get a complete detail of the event
> sequence I would recommend looking at Section Vol. 2D 6.2.3 (pg Vol. 2D
> 6-5/ pdf pg 2531), 6.3 GETSEC[ENTERACCS](pg 6-10 Vol. 2D/pdf pg 2546),
> and 6.3 GETSEC[SENTER](pg Vol. 2D 6-21/pdf pg 2557) in the Intel SDM[1].
> Section 6.2.3 gives a slightly detailed overview. Section
> GETSEC[ENTERACCS] details the requirements/procedures for entering AC
> execution mode and ACRAM (Authenticated CRAM) and section GETSEC[SENTER]
> will detail requirements/procedures for SENTER.
>=20
> To answer you additional questions I would say if you look at all the
> work that goes into protecting the ACM execution, why would you want to
> then turn around and have it use memory outside of the protected region.
> On the other hand, you are right, if the Developer's Guide says it
> doesn't need to be protected and someone somehow finds a way to cause a
> failure in the ACM through the use of a log outside of CRAM, then
> rightfully that is a bug in the ACM. This is why I asked about making it
> configurable, paranoid people could set the configuration to use the
> heap and all others could just use an external location.

And this provides no protection whatsoever to paranoid people AFAICS, unless=
 the location gets hashed before any processing occurs.

But you haven=E2=80=99t answered the most important question: what is the AC=
M doing with this log?  I feel like a lot of details are being covered but t=
he big picture is missing.

>=20
>> If GRUB is indeed done by the time anyone consumes the log, why does
>> GRUB care where the log ends up?
>=20
> This is because the log buffer allocation was made the responsibility of
> the pre-launch environment, in this case GRUB, and is communicated to
> the ACM via the os_to_mle structure.
>=20
>> And finally, the log presumably has nonzero size, and it would be nice
>> not to pin some physical memory forever for the log.  Could the kernel
>> copy it into tmpfs during boot so it's at least swappable and then
>> allow userspace to delete it when userspace is done with it?
>>=20
>=20
> Actually yes we will want to do that because when we move to enabling
> relaunching, an implementation may want to preserve the log from the
> last launch before triggering the new launch which will result in a
> reset of the DRTM PCRs and an overwriting the log.

I=E2=80=99m having a bit of trouble understanding how this log is useful for=
 a relaunch. At the point that you=E2=80=99re relaunching, the log is even l=
ess trustworthy than on first launch. At least on first launch, if you dial u=
p your secure and verified boot settings tight enough, you can have some deg=
ree of confidence in the boot environment. But on a relaunch, I don=E2=80=99=
t see how the log is useful for anything more than any other piece of kernel=
 memory.

What am I missing?


