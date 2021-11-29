Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mrq82-0005pM-5Z
	for mharc-grub-devel@gnu.org; Mon, 29 Nov 2021 18:32:10 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy@strugglers.net>)
 id 1mrq80-0005pB-M5
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:32:08 -0500
Received: from use.bitfolk.com ([85.119.80.223]:39663 helo=mail.bitfolk.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andy@strugglers.net>)
 id 1mrq7y-0004Qf-DJ
 for grub-devel@gnu.org; Mon, 29 Nov 2021 18:32:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitfolk.com
 ; s=alpha;
 h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:
 References:Message-ID:Subject:To:From:Date:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=FD0EeWxLElhEDCCJo+LNDglfTdU2TYQ20J/S3UwdH+o=; b=h2bUlBxVfX7lPHb+2Tol9vuIQP
 DhzF20mXQ20PWUjnFrBJm/0POVxeVxFTI/J41YU66bKMrmlBxREzgQT51uKFnGU0hh6zG2RrSB14l
 PKYwNEia84nexmjd7XrFPQ2+9yf555/0J6MnORrTJL7sF7xE5mVCWZwhefwgArFRAhcJ0Q+9gaAIZ
 /tbBmQLLVLt1DMqSeM+3fjd4Le/Gz9AwVsC++m2tVP7JdCbGnrHvIhUjz4JwxtLAOQB88R/aqaAfn
 V84fMq2rWnzCSLZFB9bTMHxdEROiPGmVNZtI8XLHDT20ZJpOfG2hmc+Jt6KNYj9BVn6HsbJZmZRt/
 XNepY+lg==;
Received: from andy by mail.bitfolk.com with local (Exim 4.89)
 (envelope-from <andy@strugglers.net>) id 1mrq7o-0001vB-KC
 for grub-devel@gnu.org; Mon, 29 Nov 2021 23:31:56 +0000
Date: Mon, 29 Nov 2021 23:31:55 +0000
From: Andy Smith <andy@strugglers.net>
To: grub-devel@gnu.org
Subject: Re: grub2 + xen + lz4 kernels
Message-ID: <20211129233155.4uzciychw2qtdsv4@bitfolk.com>
References: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <em3db5f780-c842-4b06-9999-dadf523ef054@desktop-19ukaum>
OpenPGP: id=BF15490B; url=http://strugglers.net/~andy/pubkey.asc
X-URL: http://strugglers.net/wiki/User:Andy
User-Agent: NeoMutt/20170113 (1.7.2)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: andy@strugglers.net
X-SA-Exim-Scanned: No (on mail.bitfolk.com); SAEximRunCond expanded to false
Received-SPF: none client-ip=85.119.80.223; envelope-from=andy@strugglers.net;
 helo=mail.bitfolk.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 29 Nov 2021 23:32:08 -0000

Hi Shaun,

On Mon, Nov 29, 2021 at 11:25:22PM +0000, Shaun Reitan wrote:
> There are a few workarounds out their, most involve a hook that decompresses
> the kernel after an update but I'm not wanting to add complexity to the
> kernel update process.

Another option is to switch the guest to Xen PVH mode. The Grub2 PVH
image can boot LZ4-compressed kernels and all versions of Ubuntu
that use LZ4 kernels also support booting as a PVH mode guest
without any change to the guest.

grub-mkimage -O i386-xenpvh -o /opt/grub/lib/pvhgrub.bin …

I am not sure that you will find anyone to work on Xen PV support
any more as I think Xen upstream would rather see you move to PVH.

Cheers,
Andy

