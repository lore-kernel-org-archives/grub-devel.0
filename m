Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lMoUB-0002Tk-W4
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2021 04:58:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59940)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lMoUA-0002Ta-Ea
 for grub-devel@gnu.org; Thu, 18 Mar 2021 04:58:30 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:46027 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1lMoU8-0001zi-LF
 for grub-devel@gnu.org; Thu, 18 Mar 2021 04:58:30 -0400
Received: from [192.168.0.3] (ip5f5aea9f.dynamic.kabel-deutschland.de
 [95.90.234.159])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id B7D732064AF11;
 Thu, 18 Mar 2021 09:58:23 +0100 (CET)
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
To: Daniel Kiper <daniel.kiper@oracle.com>,
 Darren Kenny <darren.kenny@oracle.com>
Cc: 93sam@debian.org, alexander.burmashev@oracle.com, chrco@microsoft.com,
 chris.coulson@canonical.com, cjwatson@debian.org, corsac@debian.org,
 cperry@redhat.com, dja@axtens.net, eric.snowberg@oracle.com,
 ilya.okomin@oracle.com, ivansprundel@ioactive.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, javierm@redhat.com,
 jerecox@microsoft.com, john.haxby@oracle.com, joseph.tartaro@ioactive.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com, km@mkukri.xyz,
 konrad.wilk@oracle.com, mario.limonciello@dell.com, mbenatto@redhat.com,
 mjg59@google.com, noamr@ssd-disclosure.com, nyanko@10x.moe,
 pfsmorigo@canonical.com, phcoder@gmail.com, pjones@redhat.com,
 rhughes@redhat.com, sajacobu@microsoft.com, teddy.reed@gmail.com,
 tf@miray.de, u.bauer@miray.de, xnox@ubuntu.com, grub-devel@gnu.org
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <248a100b-d4ff-ec0e-e1a8-29adfb1b5820@molgen.mpg.de>
Date: Thu, 18 Mar 2021 09:58:23 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.0
MIME-Version: 1.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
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
X-List-Received-Date: Thu, 18 Mar 2021 08:58:30 -0000

Dear Darren, dear Darren,


Am 02.03.21 um 19:00 schrieb Daniel Kiper:

Thank you very much for finding and fixing all these issues, and 
coordinating the publication.

[…]

>   .../lib/gnulib-patches/fix-null-state-deref.patch  |  12 +
>   .../gnulib-patches/fix-regcomp-uninit-token.patch  |  15 +
>   .../gnulib-patches/fix-regexec-null-deref.patch    |  12 +
>   .../lib/gnulib-patches/fix-uninit-structure.patch  |  11 +
>   .../lib/gnulib-patches/fix-unused-value.patch      |  14 +
Just a small question, if all these fixes were sent and applied upstream.


Kind regards,

Paul

