Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKNU4-0002qy-57
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2021 10:44:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57060)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lKNU2-0002nE-Ta
 for grub-devel@gnu.org; Thu, 11 Mar 2021 10:44:18 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:34677 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lKNTx-0000gx-AP
 for grub-devel@gnu.org; Thu, 11 Mar 2021 10:44:18 -0500
Received: from [192.168.0.7] (ip5f5aed13.dynamic.kabel-deutschland.de
 [95.90.237.19])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id C9D67206479C6;
 Thu, 11 Mar 2021 16:43:53 +0100 (CET)
Subject: Re: [PATCH v2 1/8] linux/arm: fix ARM Linux header layout
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 ard.biesheuvel@arm.com, Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Peter Jones <pjones@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>
References: <CADWks+b7GCBC7bd-3Kkvh9iZ_A0heQxTSSUYj4xW7Jvpfp2k6Q@mail.gmail.com>
Cc: grub-devel@gnu.org
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <08de9c3a-22b4-f8ac-d130-e975268a4512@molgen.mpg.de>
Date: Thu, 11 Mar 2021 16:43:53 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <CADWks+b7GCBC7bd-3Kkvh9iZ_A0heQxTSSUYj4xW7Jvpfp2k6Q@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 11 Mar 2021 15:44:19 -0000

Dear Dimitri,


Am 11.03.21 um 12:44 schrieb Dimitri John Ledkov:
> The patch from https://lists.gnu.org/archive/html/grub-devel/2020-10/msg00122.html
> 
> Is still not applied, and yet it is required to boot armhf linux
> kernel in qemu OVMF with grub.

Please give the example command line, and maybe even add a test.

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

I guess you could have sent v3, or kept the threading. ;-)


Kind regards,

Paul

