Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nAb7C-0006xz-TI
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2022 12:20:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nAb72-0006vh-Rw
 for grub-devel@gnu.org; Thu, 20 Jan 2022 12:20:44 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50749)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nAb6z-0007qg-Mu
 for grub-devel@gnu.org; Thu, 20 Jan 2022 12:20:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55998 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2098628AbiATRUd (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Jan 2022 18:20:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Jan 2022 18:20:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stephen Balousek <sbalousek@wickedloop.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] http: Allow use of non-standard TCP/IP ports
Message-ID: <20220120172031.b6kvhbohbo2asodp@tomti.i.net-space.pl>
References: <20220116224608.1225-1-sbalousek@wickedloop.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220116224608.1225-1-sbalousek@wickedloop.com>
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
X-List-Received-Date: Thu, 20 Jan 2022 17:20:46 -0000

On Sun, Jan 16, 2022 at 03:46:08PM -0700, Stephen Balousek wrote:
> Allow the use of HTTP servers listening on ports other 80. This is done
> with an extension to the http notation:
>
>   (http[,server[,port]])
>
>  - or -
>
>   (http[,server[:port]])
>
> Signed-off-by: Stephen Balousek <sbalousek@wickedloop.com>
> ---
>
> Thanks for that, Daniel. Sorry to have so much trouble making sense of grub_strtoul()! The change you suggested works like a charm.

No worries...

> I also fixed my example IPv6 address to be a proper "documentation" address.

You could do this for IPv4 too. There is 192.0.2.0/24 which is IPv6
documentation equivalent. It is a nit. I can do it for you before push.

So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for doing the work!

Daniel

