Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1cuz-0008Np-8h
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2022 19:59:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33500)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1o1cuu-0008Na-66
 for grub-devel@gnu.org; Wed, 15 Jun 2022 19:59:23 -0400
Received: from mx.libregerbil.fr ([195.154.177.100]:37906)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierre-louis.bonicoli@libregerbil.fr>)
 id 1o1cur-00023W-S9
 for grub-devel@gnu.org; Wed, 15 Jun 2022 19:59:19 -0400
Received: from [192.168.1.35] (lfbn-idf1-1-233-201.w82-124.abo.wanadoo.fr
 [82.124.78.201])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (Client did not present a certificate)
 by mx.libregerbil.fr (Postfix) with ESMTPSA id 4LNj2Q5Pgrz32x2;
 Thu, 16 Jun 2022 01:59:10 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=libregerbil.fr;
 s=default; t=1655337553;
 bh=rJVrEaWsQELZt0/14zVmV5B1Ep2yGOzG8vjsbUcwKCk=;
 h=Date:To:Cc:References:From:Subject:In-Reply-To:From;
 b=RmGozeXF6dBF5ePAcMSIHLUAwhU9LgWbZolV+eJr3B3JrBvfKmHG65TXbia1nTxj+
 KL3mwVEAD4bNDiKUrP6qd4NFA1h10BZ8WANSHfxMQ4E7S+/9Fc2JeKGmOZzUPn0gaR
 T6Vx6XLibx4PCLxeK6PA5hLjUaBQoWkw7q+v0sEpSqxut1XdTPmT6ZPj/x7FWZFzjK
 VQ3xs857Dk66Uqxu+yPCMZtchyu+eG5AXjzMOaAtyHRSeshtpJrKhnYOv2uSWOotWx
 +tvaROXgIrHzBz0JUIoJiFiNiYLFBBl21NO/qn4DMhE7P6icGa2tF3yECQK+HVLDJr
 Lse/Ya0Fo/hhA==
Message-ID: <71fef1d9-93fc-85a4-117e-c9e88e66933b@libregerbil.fr>
Date: Thu, 16 Jun 2022 01:59:10 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Fabian Vogt <fvogt@suse.de>
References: <20220615183022.92091-1-development@efficientek.com>
From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Subject: Re: [PATCH v4] grub-fs-tester: Add luks1 and luks2 support
In-Reply-To: <20220615183022.92091-1-development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=195.154.177.100;
 envelope-from=pierre-louis.bonicoli@libregerbil.fr; helo=mx.libregerbil.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 15 Jun 2022 23:59:23 -0000

On 15/06/2022 20.30, Glenn Washburn wrote:
> From: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
> 
> The logical sector size used by LUKS1 is 512 bytes and LUKS2 uses 512 to
> 4069 bytes. The deafualt password used is "pass", but can be overridden
> by setting the PASS environment variable. The device mapper name is set
> to the name of the temp directory so that its easy to corrolate device
> mapper name with a particular test run. Also since this name is unique
> per test run, multiple simultaneous test runs are allowed.
> 
> Note that cryptsetup is passing the --disable-locks parameter to allow
> cryptsetup run successfully when /run/lock/cryptsetup is not accessible.
> Since the device mapper name is unique per test run, there is no need to
> worry about locking the device to serialize access.
> 
> Signed-off-by: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> Update from v3:
>   * Add --force-password so that cryptsetup does not fail with the default
>     password on systems where cryptsetup is built with the password quality
>     checking library. Cryptsetup is not built this way on Debian or Ubuntu
>     systems, but on Fabian's test system, which I presume is a SUSE variant,
>     it is.
> 
> This is a heavily modified version of Pierre-Louis's v2 patch. It has
> been tested with Fabian's v3 and Josselin's v4 series for x86_64-efi.
> Some notable differences from the previous version:
>   * Rebase on to master accounting for cleanup() changes
>   * Allow multple tests runs to run simultaneously
>   * Allow specifying alternate password with environment variable
>   * Fixed bug in previous version where LC_ALL=C was being set for echo and
>     not run_it
>   * Make output on UUID fail consistent with other filesystems
>   * Allow tests to work with older cryptsetups
>   * Fixed bug where luks1 tests were actually testing luks2
>   * Address my review comments
> 
> Note: The luks2 test will fail without some form of working grub-probe
> support for luks2. This patch is independent of the above mentioned
> patch series, will apply without them just fine, and can be reviewed
> independently.
> 
> Glenn

Thanks for these updates. I ran the luks1_test and luks2_test tests 
successfully on top of the following patches:
- [PATCH v3] disk/cryptodisk: When cheatmounting, use the sector info of 
the cheat device
- [PATCH v5 2/2] devmapper/getroot: Set up cheated LUKS2 cryptodisk 
mount from DM parameters

-- 
Pierre-Louis Bonicoli

