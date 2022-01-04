Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n4tGH-00044l-2M
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2022 18:30:40 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51122)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1n4tGC-00042Z-IL
 for grub-devel@gnu.org; Tue, 04 Jan 2022 18:30:33 -0500
Received: from [2607:f8b0:4864:20::b2e] (port=35509
 helo=mail-yb1-xb2e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1n4tGA-0005bO-TA
 for grub-devel@gnu.org; Tue, 04 Jan 2022 18:30:32 -0500
Received: by mail-yb1-xb2e.google.com with SMTP id j83so93985833ybg.2
 for <grub-devel@gnu.org>; Tue, 04 Jan 2022 15:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=5DseIDAhHIUvaiJFT/DhqflkivWbJJhnMmqOVzsJICo=;
 b=BmBAm7/zdRwsd/aXjltglrNg6UIbdOanBv4QzdLm4mKlZf2r4HGzmeNT9dyGqDmWfV
 nZu4tDtvkoTobnFM7ilLBiuw76IArRCusZlFthhUMDVr82+eqmPWEHDwo4mj6k/VMiF3
 LNCb24EBsLqlUSdoGhAx8HLAyrlOvnt03Nzzr2BpZFBvvWlnGF2JO/+cIp65PtLzgjZA
 5k/bbIiG5wC9DSUkH7oaCV6ZQm6ObG9JszeIz/F1mBifsT4ORbQ1KD7NuR4qtxjXrQgu
 4wi/dx82zSYFqe20CMBiSdKnW4IPmo4HzekNVpWOPG7Kq0II5TUcA97V7EIlU8if2eUE
 VtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=5DseIDAhHIUvaiJFT/DhqflkivWbJJhnMmqOVzsJICo=;
 b=hJLsFj1AkKz1iuEVlnHcIwDhFFX1JuRLrMRccgDvxMRdi9hkASdbbjlbC7NiunZ9Uv
 CDdjtGYBHrfoGFzcDuwE6COrqSEIyweTjsXaiS63FUv4ELGpcFSxPg+lElzU5w9p357n
 h+hNcBMKya7J3r48N5vprdGywWkY79BEsRsHPc84N32c3uSOqOsXsaq9eifc9HVntySG
 M8EtFc4gsOroqMTSOeDuPoNwEq27IKXMjPERQyzkrSl7+8OnNQdFzNAAXoWN4tI5EgHr
 p+B0d1/zxJ7eflb+5ApCwX3nibQX2BsdZGWonQtvIeP+TO3YRNI+CQN04hkrDxUe/i4U
 z0uQ==
X-Gm-Message-State: AOAM533qn7YIYEMHAMPIIxftiMQoA9lDQtAhz6MsgbShMazjtBcS6oOg
 cQRkHaY7aLOHni4qaaKCggai8TGoeQ/TmOg0jaI=
X-Google-Smtp-Source: ABdhPJzshQ6BdbylAly8fvOHxSEG1/RQl909JjClfjTEBCiy5/1DmPvYJtfn+lCkw3cRNCemo+vRH59DoVmgzOgaZeg=
X-Received: by 2002:a25:4002:: with SMTP id n2mr19679569yba.547.1641339029903; 
 Tue, 04 Jan 2022 15:30:29 -0800 (PST)
MIME-Version: 1.0
References: <cover.1641092534.git.development@efficientek.com>
 <ee04480ba63a41ffff2ac55cfb985d0600a21ed8.1641092534.git.development@efficientek.com>
 <20220104154222.142bd77e@crass-HP-ZBook-15-G2>
 <20220104160656.18fbd917@crass-HP-ZBook-15-G2>
 <CABqXoSf2qvsO=-NvSka=SnZk8ce4+2dwLki=zR_RShiwDvWKgg@mail.gmail.com>
In-Reply-To: <CABqXoSf2qvsO=-NvSka=SnZk8ce4+2dwLki=zR_RShiwDvWKgg@mail.gmail.com>
From: Dmitry <reagentoo@gmail.com>
Date: Wed, 5 Jan 2022 02:30:19 +0300
Message-ID: <CABqXoScxMLKNm5A9NzEfZLq9p-jhZ0xdn8qS2wQmi=AzgYLzBQ@mail.gmail.com>
Subject: Re: [PATCH v8 3/7] cryptodisk: enable the backends to implement
 detached headers
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel <grub-devel@gnu.org>, 
 "Denis 'GNUtoo' Carikli" <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Content-Type: multipart/alternative; boundary="000000000000d55e1405d4ca05af"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b2e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2e;
 envelope-from=reagentoo@gmail.com; helo=mail-yb1-xb2e.google.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Jan 2022 23:30:34 -0000

--000000000000d55e1405d4ca05af
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 01:57, Dmitry <reag=
entoo@gmail.com>:

>
>
> =D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 01:07, Glenn Wash=
burn <development@efficientek.com>:
>
>> On Tue, 4 Jan 2022 15:42:22 -0600
>> Glenn Washburn <development@efficientek.com> wrote:
>>
>> I'm generally very pro-flexibility, but I'm not sure I like this from a
>> user perspective. For the common case, which is detached headers in a
>> file, this will cause the user to do more work (create a loopback
>> device of the file). What's a reasonable scenario where a user would
>> want the detached header on a device as opposed to a file system? Am I
>> correct in thinking that you use such functionality?
>>
>
> Actually no, I only use a file for the external header, not a disk.
> I have now looked at the patches again and will try to state my point of
> view in
> more detail:
>
> I don't think the hdr_file field as it stands in the patch set is
> relevant. I mean
> the hdr_file field of type grub_file_t in the grub_cryptomount_args
> structure.
> Even the grub_disk_t type may not be relevant here. You could only pass
> a header file name or a disk name (as char*) through this structure. This
> would
> reflect the essence of this structure, but further implementation the cod=
e
> will
> not be pretty in this case.
>
> I still suggest expanding the number of parameters for the recover_key
> function
> and use grub_disk_t to pass the header from the user directly.
>

Although in general I'm quite satisfied with the current patch set. It
suits my
requirements. Maybe disk may be really useless and I overdid it.. It will
only
remain to add the master key parameter in the future.

--000000000000d55e1405d4ca05af
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">=D1=81=D1=80, 5 =D1=8F=D0=BD=D0=B2. 2=
022 =D0=B3. =D0=B2 01:57, Dmitry &lt;<a href=3D"mailto:reagentoo@gmail.com"=
>reagentoo@gmail.com</a>&gt;:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D=
"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=D1=81=D1=80, 5 =D1=8F=
=D0=BD=D0=B2. 2022 =D0=B3. =D0=B2 01:07, Glenn Washburn &lt;<a href=3D"mail=
to:development@efficientek.com" target=3D"_blank">development@efficientek.c=
om</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On T=
ue, 4 Jan 2022 15:42:22 -0600<br>
Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com" target=3D=
"_blank">development@efficientek.com</a>&gt; wrote:<br>
<br>
I&#39;m generally very pro-flexibility, but I&#39;m not sure I like this fr=
om a<br>
user perspective. For the common case, which is detached headers in a<br>
file, this will cause the user to do more work (create a loopback<br>
device of the file). What&#39;s a reasonable scenario where a user would<br=
>
want the detached header on a device as opposed to a file system? Am I<br>
correct in thinking that you use such functionality?<br></blockquote><div><=
br></div><div>Actually no, I only use a file for the external header, not a=
 disk.</div><div>I have now looked at the patches again and will try to sta=
te my point of view in</div><div>more detail:<br><br>I don&#39;t think the =
hdr_file field as it stands in the patch set is relevant. I mean</div><div>=
the hdr_file field of type grub_file_t in the grub_cryptomount_args structu=
re.</div><div>Even the grub_disk_t type may not be relevant here. You could=
 only pass</div><div>a header file name or a disk name (as char*) through t=
his structure. This would</div><div>reflect the essence of this structure, =
but further implementation the code will</div><div>not be pretty in this ca=
se.<br><br>I still suggest expanding the number of parameters for the recov=
er_key function</div><div>and use grub_disk_t to pass the header from the u=
ser directly.</div></div></div></blockquote><div><br></div><div>Although in=
 general I&#39;m quite satisfied with the current patch set. It suits my</d=
iv><div>requirements. Maybe <span class=3D"gmail-VIiyi" lang=3D"en"><span c=
lass=3D"gmail-JLqJ4b gmail-ChMk0b"><span>disk may be really useless</span><=
/span></span> and I overdid it.. It will only</div><div>remain to add the m=
aster key parameter in the future.<br></div><div>=C2=A0</div></div></div>

--000000000000d55e1405d4ca05af--

