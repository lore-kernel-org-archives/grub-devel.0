Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klB3p-0007u1-RF
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 08:23:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38370)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1klB3m-0007sX-3G
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:23:43 -0500
Received: from mx3.molgen.mpg.de ([141.14.17.11]:48965 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1klB3g-0008FZ-SB
 for grub-devel@gnu.org; Fri, 04 Dec 2020 08:23:41 -0500
Received: from [192.168.0.2] (ip5f5af1d8.dynamic.kabel-deutschland.de
 [95.90.241.216])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1065B2064784C;
 Fri,  4 Dec 2020 14:23:24 +0100 (CET)
Subject: Re: [SPECIFICATION RFC] The firmware and bootloader log specification
To: Wim Vervoorn <wvervoorn@eltan.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: coreboot@coreboot.org, LKML <linux-kernel@vger.kernel.org>,
 systemd-devel@lists.freedesktop.org, trenchboot-devel@googlegroups.com,
 U-Boot Mailing List <u-boot@lists.denx.de>, x86@kernel.org,
 xen-devel@lists.xenproject.org, alecb@umass.edu,
 alexander.burmashev@oracle.com, allen.cryptic@gmail.com,
 andrew.cooper3@citrix.com, ard.biesheuvel@linaro.org,
 "btrotter@gmail.com" <btrotter@gmail.com>, dpsmith@apertussolutions.com,
 eric.devolder@oracle.com, eric.snowberg@oracle.com, hpa@zytor.com,
 hun@n-dimensional.de, javierm@redhat.com, joao.m.martins@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com, krystian.hebel@3mdeb.com,
 leif@nuviainc.com, lukasz.hawrylko@intel.com, luto@amacapital.net,
 michal.zygowski@3mdeb.com, Matthew Garrett <mjg59@google.com>,
 mtottenh@akamai.com, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 piotr.krol@3mdeb.com, pjones@redhat.com, roger.pau@citrix.com,
 ross.philipson@oracle.com, tyhicks@linux.microsoft.com,
 Heinrich Schuchardt <xypron.glpk@gmx.de>
References: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
 <CAODwPW9dxvMfXY=92pJNGazgYqcynAk72EkzOcmF7JZXhHTwSQ@mail.gmail.com>
 <6c1e79be210549949c30253a6cfcafc1@Eltsrv03.Eltan.local>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <9b614471-0395-88a5-1347-66417797e39d@molgen.mpg.de>
Date: Fri, 4 Dec 2020 14:23:23 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.1
MIME-Version: 1.0
In-Reply-To: <6c1e79be210549949c30253a6cfcafc1@Eltsrv03.Eltan.local>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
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
X-List-Received-Date: Fri, 04 Dec 2020 13:23:43 -0000

Dear Wim, dear Daniel,


First, thank you for including all parties in the discussion.
Am 04.12.20 um 13:52 schrieb Wim Vervoorn:

> I agree with you. Using an existing standard is better than inventing
> a new one in this case. I think using the coreboot logging is a good
> idea as there is indeed a lot of support already available and it is
> lightweight and simple.
In my opinion coreboot’s format is lacking, that it does not record the 
timestamp, and the log level is not stored as metadata, but (in 
coreboot) only used to decide if to print the message or not.

I agree with you, that an existing standard should be used, and in my 
opinion it’s Linux message format. That is most widely supported, and 
existing tools could then also work with pre-Linux messages.

Sean Hudson from Mentor Graphics presented that idea at Embedded Linux 
Conference Europe 2016 [1]. No idea, if anything came out of that 
effort. (Unfortunately, I couldn’t find an email. Does somebody have 
contacts at Mentor to find out, how to reach him?)


Kind regards,

Paul


[1]: 
http://events17.linuxfoundation.org/sites/events/files/slides/2016-10-12%20-%20ELCE%20-%20Shared%20Logging%20-%20Part%20Deux.pdf

