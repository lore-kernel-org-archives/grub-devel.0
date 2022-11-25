Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyd6b-0002Gf-59
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2022 13:07:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1oyd6Z-0002GP-1F
 for grub-devel@gnu.org; Fri, 25 Nov 2022 13:07:15 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1oyd6X-0005va-2E
 for grub-devel@gnu.org; Fri, 25 Nov 2022 13:07:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=einval.com; 
 s=default;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:
 Subject:Cc:To:From:Date:From:Reply-To:Subject:Content-Transfer-Encoding:
 Content-ID:Content-Description:X-Debbugs-Cc;
 bh=SkqOfoHbz8j/JiHBcNIfeDUhJlSc7UTJHh1CbFMGeJo=; b=OGhMva2GkDrpjft0L6DPT5h3KY
 gUbFmzJQHuBZrxTACk8rn82J/SJMXkSmB4JhwYAAyNJLK1rpTTgh89bHlJ7Mp3vnIeTN1uQ5bLAVb
 3KS3ZVyXsVC2ufLCCCyq5sEln5aiPoCoGKlNsYyYTOiUoEANJ/yo049nBG7atRzmrnW2ZVrZPi8D3
 gAJjF43DXhH1xjZq7O+E+aJnMJMCrNA/QXgQOBYle3mmmdLKYNKiwHbL66vF3ZF0B4U9Wp8vLWAY7
 hOaIJ16kFwEFGTpJeHAjnAdjpaGXq/1lWlpQ+KVHAuiBa/b0O0k4FCZGsf8IJe2kKJWgIiMOTPXEd
 hyRBF39Q==;
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.92)
 (envelope-from <steve@einval.com>)
 id 1oyd6O-0001Nn-6V; Fri, 25 Nov 2022 18:07:04 +0000
Received: from steve by tack.einval.org with local (Exim 4.94.2)
 (envelope-from <steve@einval.com>)
 id 1oyd3j-006Asj-Ba; Fri, 25 Nov 2022 18:04:19 +0000
Date: Fri, 25 Nov 2022 18:04:19 +0000
From: Steve McIntyre <steve@einval.com>
To: sudhakar <sudhakar@linux.ibm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 1021846@bugs.debian.org, programmer11180@programist.ru, dja@axtens.net
Subject: Re: [programmer11180@programist.ru: Bug#1021846: grub-install is
 broken since 2.06-3: error: unknown filesystem]
Message-ID: <20221125180410.GU4132468@tack.einval.com>
References: <20221115183132.GJ3245702@tack.einval.com>
 <20221124150919.4gyme4ctscigrmws@tomti.i.net-space.pl>
 <da7d019c85dca93dc3ae47654a688357@linux.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <da7d019c85dca93dc3ae47654a688357@linux.ibm.com>
X-attached: none
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=93.93.131.118; envelope-from=steve@einval.com;
 helo=cheddar.halon.org.uk
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 25 Nov 2022 18:07:15 -0000

Hi Sudhakar!

On Fri, Nov 25, 2022 at 10:52:39AM +0530, sudhakar wrote:
>Hi Steve,
>
>It seems invalid Commit id which you reported. It should be
>4bd9877f62166b7e369773ab92fe24a39f6515f8
>did you applied below patch and tested? Could you please confirm that.
>
>fs/f2fs: Do not read past the end of nat journal entries
>
>https://git.savannah.gnu.org/cgit/grub.git/patch/?id=4bd9877f62166b7e369773ab92fe24a39f6515f8

It's exactly the same patch, just the commit hash is different when
pulled into our 2.06 tree.

Cheers,

Steve
-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
Welcome my son, welcome to the machine.


