Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ph9jx-0008Mb-0e
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2023 09:51:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ph9jv-0008MO-Iv
 for grub-devel@gnu.org; Tue, 28 Mar 2023 09:51:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ph9jt-0000Ve-VD
 for grub-devel@gnu.org; Tue, 28 Mar 2023 09:51:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34986 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183359AbjC1Nvs (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Mar 2023 15:51:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Mar 2023 15:51:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, rw@suse.com, javierm@redhat.com
Subject: Re: [PATCH v1] emu/linux: work around systemctl kexec returning
Message-ID: <20230328135145.7sgtd5sgvehl5osn@tomti.i.net-space.pl>
References: <20230323155951.12892-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230323155951.12892-1-rharwood@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 28 Mar 2023 13:51:55 -0000

On Thu, Mar 23, 2023 at 11:59:51AM -0400, Robbie Harwood wrote:
> Per systemctl(1), it "is asynchronous; it will return after the reboot
> operation is enqueued, without waiting for it to complete".  This
> differs from kexec(8), which calls reboot(2) and therefore does not
> return.
>
> When not using fallback, this confusingly results in:
>
>     error trying to perform 'systemctl kexec': 0
>     Aborted. Press any key to exit.
>
> on screen for a bit, followed by successful kexec.
>
> To reduce the liklihood of hitting this case, add a delay on succesful
> return.  Ultimately, the systemd interface is racy: we can't avoid it
> entirely unless we never fallback on success.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

