Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gQD0V-0000hR-0b
	for mharc-grub-devel@gnu.org; Fri, 23 Nov 2018 10:04:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8582a9f6d=roger.pau@citrix.com>)
	id 1gQD0S-0000f0-CR
	for grub-devel@gnu.org; Fri, 23 Nov 2018 10:04:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8582a9f6d=roger.pau@citrix.com>)
	id 1gQD0P-0004AL-6F
	for grub-devel@gnu.org; Fri, 23 Nov 2018 10:04:32 -0500
Received: from smtp.ctxuk.citrix.com ([185.25.65.24]:2383
	helo=SMTP.EU.CITRIX.COM)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8582a9f6d=roger.pau@citrix.com>)
	id 1gQD0O-00046r-Sa
	for grub-devel@gnu.org; Fri, 23 Nov 2018 10:04:29 -0500
X-IronPort-AV: E=Sophos;i="5.56,270,1539648000"; d="scan'208";a="82280199"
Date: Fri, 23 Nov 2018 16:04:20 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: <grub-devel@gnu.org>, <xen-devel@lists.xen.org>, <phcoder@gmail.com>,
	<daniel.kiper@oracle.com>, <hans@knorrie.org>
Subject: Re: [PATCH v5 13/20] xen: setup Xen specific data for PVH
Message-ID: <20181123150420.7nrnpez73ynoc44p@mac>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-14-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20181121142855.13537-14-jgross@suse.com>
User-Agent: NeoMutt/20180716
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Nov 2018 15:04:33 -0000

On Wed, Nov 21, 2018 at 03:28:48PM +0100, Juergen Gross wrote:
> Initialize the needed Xen specific data. This is:
> 
> - the Xen start of day page containing the console and Xenstore ring
>   page PFN and event channel
> - the grant table
> - the shared info page
> 
> Write back the possibly modified memory map to the hypervisor in case
> the guest is reading it from there again.
> 
> Set the RSDP address for the guest from the start_info page passed
> as boot parameter.
> 
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

LGTM:

Reviewed-by: Roger Pau Monné <roger.pau@citrix.com>

