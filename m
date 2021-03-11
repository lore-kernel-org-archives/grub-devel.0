Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKNJP-00049c-UM
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2021 10:33:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lKNJL-00044b-EP
 for grub-devel@gnu.org; Thu, 11 Mar 2021 10:33:16 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:48397)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lKNJJ-00039R-JJ
 for grub-devel@gnu.org; Thu, 11 Mar 2021 10:33:15 -0500
Received: from mail-il1-f200.google.com ([209.85.166.200])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1lKNJH-0006EK-8H
 for grub-devel@gnu.org; Thu, 11 Mar 2021 15:33:11 +0000
Received: by mail-il1-f200.google.com with SMTP id s12so15737498ilh.20
 for <grub-devel@gnu.org>; Thu, 11 Mar 2021 07:33:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=odzNudPXe+ZEZzHuctHq0zvnU7emhMFB4FxOSXcVLkw=;
 b=pzwTzdKYb8VYV2esgf33kk7gR5xqHw3vL9KAaxCTjuYz9BikpRAgrnrmrqiDbdeOD4
 hrhVlpMl+eU0KuuXOV4g56/QzyE6q+p6o7ufvE6PNafRDYLk1SdHGoHSMEpLbyGKfdbe
 Up25HI8lMQkixQBY54L5TKa4sCriZaqpPdvJWlbNl0jxunIPOVZpmqmmWPIX1P+X/lW5
 feRf0jCnRuYo2XdIISF0BdzASDLWx2RshvQqldIajexayPXegN46VwO+DP0l8HjLEcho
 2gphAhyUA0V0FE21oNl1CZmfMCWihEcDCxZPOJaZRdXMJHs89ru2K19Q6IO+S/hU10NB
 qg5A==
X-Gm-Message-State: AOAM533FPggz9DmH08te4dIkz7Y9IS3/DQbQzc9JzvlFZvhR2y++u+DA
 rjdIcKAYTnOchMn79nXCUTge7z65UuFXMe+INpIooVcUNBVs52bHlglR6L8TMVl24Fw5MoF8e4x
 pDdp4fz51W+OzNPe6dUVP/yELTvOxhSyrI3WvreEAchgp
X-Received: by 2002:a02:c002:: with SMTP id y2mr4134281jai.107.1615476790326; 
 Thu, 11 Mar 2021 07:33:10 -0800 (PST)
X-Google-Smtp-Source: ABdhPJytWaJO1YbqUuem7C3pYYsZbIseMkblzTvWxtklfhpCBl6RO6TJjL6b1NZaEPE5yjHdBajhFL2ttrgmKqmYpOQ=
X-Received: by 2002:a02:c002:: with SMTP id y2mr4134263jai.107.1615476790071; 
 Thu, 11 Mar 2021 07:33:10 -0800 (PST)
MIME-Version: 1.0
References: <CADWks+b7GCBC7bd-3Kkvh9iZ_A0heQxTSSUYj4xW7Jvpfp2k6Q@mail.gmail.com>
In-Reply-To: <CADWks+b7GCBC7bd-3Kkvh9iZ_A0heQxTSSUYj4xW7Jvpfp2k6Q@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Thu, 11 Mar 2021 15:32:34 +0000
Message-ID: <CADWks+YKxvhZ-n-5hFO9zr4M0fbumjDuFT75KoWxVCg-R+U--g@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] linux/arm: fix ARM Linux header layout
To: ard.biesheuvel@arm.com, The development of GNU GRUB <grub-devel@gnu.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Peter Jones <pjones@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=dimitri.ledkov@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 Mar 2021 15:33:18 -0000

On Thu, Mar 11, 2021 at 11:44 AM Dimitri John Ledkov
<dimitri.ledkov@canonical.com> wrote:
>
> The patch from https://lists.gnu.org/archive/html/grub-devel/2020-10/msg00122.html
>
> Is still not applied, and yet it is required to boot armhf linux
> kernel in qemu OVMF with grub.
>
> It is applied in rhboot/grub2
> https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/0143-Make-linux_arm_kernel_header.hdr_offset-be-at-the-ri.patch
>
> And it is applied in OpenSUSE too
> https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/0005-Make-linux_arm_kernel_header.hdr_offset-be-at-the-ri.patch?expand=1
>
> I want to apply it in Ubuntu too.
>
> It is still not present in grub2 mainline, and applies cleanly.
>
> Can it please be applied?

And to respond to
https://lists.gnu.org/archive/html/grub-devel/2020-11/msg00014.html

All of the above mentioned distros carry further patches to use
LoadImage api to boot on armhf just like arm64 loader does, and then
hdr_header/offset are being accessed and things blow up. So the header
is wrong, doesn't blow up in upstream configuration, but will once
LoadImage is used on armhf upstream too.
Please fix the header. Even when not used, it should not be a lie.

-- 
Regards,

Dimitri.

