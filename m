Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVvxy-0002Kg-5L
	for mharc-grub-devel@gnu.org; Thu, 30 Sep 2021 09:19:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45634)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+4ff9639f648264c4ffee+6612+infradead.org+hch@casper.srs.infradead.org>)
 id 1mVoiW-0007It-49
 for Grub-devel@gnu.org; Thu, 30 Sep 2021 01:34:48 -0400
Received: from casper.infradead.org ([2001:8b0:10b:1236::1]:49012)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+4ff9639f648264c4ffee+6612+infradead.org+hch@casper.srs.infradead.org>)
 id 1mVoiT-0003Y2-BA
 for Grub-devel@gnu.org; Thu, 30 Sep 2021 01:34:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description;
 bh=OUxH/Pgh4K+xkldr1hsX43Vy+ustmag9uOCJUk2A5Kc=; b=eexENmGPTg2PKBV6fyj6djJnhO
 5RQ6K0kCWpo6FTRlOovKPaycEH8wLo0qLgLqLopOhMWZ8dvbB8orFfHqS2gxuQvJTLLcP5jPLt8Ul
 jp6Ew2xhvfvRTIxgXidHDl9Q33jKB0zs+4tjYvjsJhqmMdTEacxQqtX6+lE5CzDLNtCOPamoP0RsQ
 GanFdwwaqmdDvaioh4sFsCTVmftnwi6KzWtsPznEYN4wSd5tLK+pYwWNdkEDHNXm/NwfhtD4oSiji
 ryf4vsrRKNCzelD4WRoUzrhn9ipYheW05RjKexEqy7W9dEuPxGwAn7uLHlsysF/xnCj2DKIqlAUa9
 6tzc70kw==;
Received: from hch by casper.infradead.org with local (Exim 4.94.2 #2 (Red Hat
 Linux)) id 1mVohX-00CX4x-Vl; Thu, 30 Sep 2021 05:33:58 +0000
Date: Thu, 30 Sep 2021 06:33:47 +0100
From: Christoph Hellwig <hch@infradead.org>
To: Qu Wenruo <wqu@suse.com>
Cc: Grub-devel@gnu.org,
 "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: About the code style requirement
Message-ID: <YVVMOzTUMF/JTY/1@infradead.org>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by
 casper.infradead.org. See http://www.infradead.org/rpr.html
Received-SPF: none client-ip=2001:8b0:10b:1236::1;
 envelope-from=BATV+4ff9639f648264c4ffee+6612+infradead.org+hch@casper.srs.infradead.org;
 helo=casper.infradead.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 30 Sep 2021 09:19:12 -0400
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
X-List-Received-Date: Thu, 30 Sep 2021 05:34:48 -0000

On Wed, Sep 29, 2021 at 01:41:09PM +0800, Qu Wenruo wrote:
> Hi,
> 
> I'm recently considering to cross-port btrfs-progs/U-boot btrfs code to
> GRUB, so that we can have more unified code base, with more features (and
> of-course bug fixes)

The GPLv2 only kernel code is not going be much use for the GPLv3+ grub
code.

