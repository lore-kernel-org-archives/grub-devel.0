Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mgRNk-0002A0-IC
	for mharc-grub-devel@gnu.org; Fri, 29 Oct 2021 08:53:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50740)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dsterba@suse.cz>) id 1mgRNh-00026Y-AK
 for grub-devel@gnu.org; Fri, 29 Oct 2021 08:53:14 -0400
Received: from smtp-out2.suse.de ([195.135.220.29]:44674)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dsterba@suse.cz>) id 1mgRNb-0004vQ-W7
 for grub-devel@gnu.org; Fri, 29 Oct 2021 08:53:12 -0400
Received: from relay2.suse.de (relay2.suse.de [149.44.160.134])
 by smtp-out2.suse.de (Postfix) with ESMTP id 27FDE1FD65;
 Fri, 29 Oct 2021 12:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
 t=1635511983;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BL0X6M+QIrpizYGDbr7+BVnUeMlbZqi1Bv6eM3mA81I=;
 b=i5EcHRWNv7V/p3d4KCKwJ5he1ac2bAayIQ7px8wUKoEagr1Y8I0mXXpEGuQ/MFx+/M05iA
 CR0K5vC31/0up8mMdploZjhXDyp6Ot1EYfQrVMGoDg/UDyg4/TaykHG9QlK7tFcfIqR1y+
 Kx17jlNn7WDZg3zxjH42jdOnJIXO3HU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
 s=susede2_ed25519; t=1635511983;
 h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
 cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BL0X6M+QIrpizYGDbr7+BVnUeMlbZqi1Bv6eM3mA81I=;
 b=l7weRgiVyWNv6hhQwVzS1JI6hfGwPql3cMcjt5QWRMrXvaERvYTDBZ8EthaKl1Ax9CcABy
 NDJZt6qVQayLiVDg==
Received: from ds.suse.cz (ds.suse.cz [10.100.12.205])
 by relay2.suse.de (Postfix) with ESMTP id 1FA41A3B85;
 Fri, 29 Oct 2021 12:53:03 +0000 (UTC)
Received: by ds.suse.cz (Postfix, from userid 10065)
 id 0FB5EDA7A9; Fri, 29 Oct 2021 14:52:29 +0200 (CEST)
Date: Fri, 29 Oct 2021 14:52:29 +0200
From: David Sterba <dsterba@suse.cz>
To: Qu Wenruo <wqu@suse.com>
Cc: grub-devel@gnu.org, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] fs/btrfs: Make extent item iteration to handle gaps
Message-ID: <20211029125229.GY20319@twin.jikos.cz>
Reply-To: dsterba@suse.cz
Mail-Followup-To: dsterba@suse.cz, Qu Wenruo <wqu@suse.com>,
 grub-devel@gnu.org, linux-btrfs@vger.kernel.org
References: <20211016014049.201556-1-wqu@suse.com>
 <3845c0be-6ed8-171e-67c2-92a6f80a60cd@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3845c0be-6ed8-171e-67c2-92a6f80a60cd@suse.com>
User-Agent: Mutt/1.5.23.1-rc1 (2014-03-12)
Received-SPF: pass client-ip=195.135.220.29; envelope-from=dsterba@suse.cz;
 helo=smtp-out2.suse.de
X-Spam_score_int: -39
X-Spam_score: -4.0
X-Spam_bar: ----
X-Spam_report: (-4.0 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-List-Received-Date: Fri, 29 Oct 2021 12:53:14 -0000

On Thu, Oct 28, 2021 at 03:36:10PM +0800, Qu Wenruo wrote:
> Gentle ping?
> 
> Without this patch, the new mkfs.btrfs NO_HOLES feature would break any 
> kernel/initramfs with hole in it.

Just to clarify, it's not a new feature, it's been out for a long time
(since 3.14).  The new thing is that it's going to be enabled by default
so the potential impact would be higher.

