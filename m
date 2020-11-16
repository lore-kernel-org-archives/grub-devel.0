Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1keZMo-0001g9-CM
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2020 02:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38042)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ulrich.Windl@rz.uni-regensburg.de>)
 id 1keYWi-0002xt-1r
 for grub-devel@gnu.org; Mon, 16 Nov 2020 02:02:12 -0500
Received: from mx3.uni-regensburg.de ([194.94.157.148]:46546)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ulrich.Windl@rz.uni-regensburg.de>)
 id 1keYWg-0004c8-3y
 for grub-devel@gnu.org; Mon, 16 Nov 2020 02:02:11 -0500
Received: from mx3.uni-regensburg.de (localhost [127.0.0.1])
 by localhost (Postfix) with SMTP id 3FC956000054
 for <grub-devel@gnu.org>; Mon, 16 Nov 2020 08:02:03 +0100 (CET)
Received: from gwsmtp.uni-regensburg.de (gwsmtp1.uni-regensburg.de
 [132.199.5.51])
 by mx3.uni-regensburg.de (Postfix) with ESMTP id 8E0F36000050
 for <grub-devel@gnu.org>; Mon, 16 Nov 2020 08:02:02 +0100 (CET)
Received: from uni-regensburg-smtp1-MTA by gwsmtp.uni-regensburg.de
 with Novell_GroupWise; Mon, 16 Nov 2020 08:02:02 +0100
Message-Id: <5FB223E8020000A10003CB88@gwsmtp.uni-regensburg.de>
X-Mailer: Novell GroupWise Internet Agent 18.3.0 
Date: Mon, 16 Nov 2020 08:02:00 +0100
From: "Ulrich Windl" <Ulrich.Windl@rz.uni-regensburg.de>
To: <coreboot@coreboot.org>,<grub-devel@gnu.org>,
 <trenchboot-devel@googlegroups.com>, <x86@kernel.org>,
 <u-boot@lists.denx.de>,
 "systemd-devel@lists.freedesktop.org" <systemd-devel@lists.freedesktop.org>,
 <xen-devel@lists.xenproject.org>, <daniel.kiper@oracle.com>,
 <linux-kernel@vger.kernel.org>
Cc: <krystian.hebel@3mdeb.com>,<michal.zygowski@3mdeb.com>,
 <piotr.krol@3mdeb.com>, <mtottenh@akamai.com>, <luto@amacapital.net>,
 <dpsmith@apertussolutions.com>, <andrew.cooper3@citrix.com>,
 <roger.pau@citrix.com>, <allen.cryptic@gmail.com>,
 <btrotter@gmail.com>, <phcoder@gmail.com>,
 <lukasz.hawrylko@intel.com>, <ard.biesheuvel@linaro.org>,
 <tyhicks@linux.microsoft.com>, <pmenzel@molgen.mpg.de>,
 <hun@n-dimensional.de>, <leif@nuviainc.com>,
 <alexander.burmashev@oracle.com>, <eric.devolder@oracle.com>,
 <eric.snowberg@oracle.com>, <joao.m.martins@oracle.com>,
 <kanth.ghatraju@oracle.com>, <konrad.wilk@oracle.com>,
 <ross.philipson@oracle.com>, <javierm@redhat.com>,
 <pjones@redhat.com>, <alecb@umass.edu>, "H. Peter Anvin" <hpa@zytor.com>
Subject: Antw: [EXT] [systemd-devel] [SPECIFICATION RFC] The firmware
 and bootloader log specification
References: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
In-Reply-To: <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Received-SPF: pass client-ip=194.94.157.148;
 envelope-from=Ulrich.Windl@rz.uni-regensburg.de; helo=mx3.uni-regensburg.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/11/16 02:02:03
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 16 Nov 2020 02:55:59 -0500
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
X-List-Received-Date: Mon, 16 Nov 2020 07:02:12 -0000

>>> Daniel Kiper <daniel.kiper@oracle.com> schrieb am 14.11.2020 um 00:52 in
Nachricht <20201113235242.k6fzlwmwm2xqhqsi@tomti.i.net-space.pl>:
...
> The members of struct bf_log_msg:
>   ‑ size: total size of bf_log_msg struct,
>   ‑ ts_nsec: timestamp expressed in nanoseconds starting from 0,

Who or what defines t == 0?
...

Regards,
Ulrich Windl


