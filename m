Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1flh7t-0008TW-QW
	for mharc-grub-devel@gnu.org; Fri, 03 Aug 2018 16:56:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58355)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=075301e21c=mjg59@cavan.codon.org.uk>)
	id 1flh7r-0008SP-Lz
	for grub-devel@gnu.org; Fri, 03 Aug 2018 16:56:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=075301e21c=mjg59@cavan.codon.org.uk>)
	id 1flh7r-0007ZP-5I
	for grub-devel@gnu.org; Fri, 03 Aug 2018 16:56:43 -0400
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:44958)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71)
	(envelope-from <prvs=075301e21c=mjg59@cavan.codon.org.uk>)
	id 1flh7q-0007Z9-Uz
	for grub-devel@gnu.org; Fri, 03 Aug 2018 16:56:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=ts1nAbWNQsI06OtLjNMr2jLMiRywjl76KZptiVEnBuo=; 
	b=NwSuCiUrCfdSsM6HqgaC7VsU+rc06Kge1SVFbdV+77bOQM+TbUrTacrrEXIo0ZR8avz4Fm01J8fgCcjBb7rHPCn63iJ85FisFJINea3kyhSUqn/TQYFgyJpeWrKXFRnaKLOO7iNWS9CrUfyOCUQEUQJrCcDMlOvrnIwxyYkyR80=;
Received: from mjg59 by cavan.codon.org.uk with local (Exim 4.84_2)
	(envelope-from <mjg59@cavan.codon.org.uk>)
	id 1flh7p-0000Se-Ni; Fri, 03 Aug 2018 21:56:41 +0100
Date: Fri, 3 Aug 2018 21:56:41 +0100
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, dpsmith.dev@gmail.com, eric.snowberg@oracle.com,
	javierm@redhat.com, jonmccune@google.com, kanth.ghatraju@oracle.com,
	keng-yu.lin@hpe.com, konrad.wilk@oracle.com,
	leif.lindholm@linaro.org, phcoder@gmail.com,
	philip.b.tricca@intel.com, ross.philipson@oracle.com
Subject: Re: [PATCH RFC v2 1/5] verifiers: File type for fine-grained
	signature-verification controlling
Message-ID: <20180803205641.GB1432@srcf.ucam.org>
References: <1533303598-13233-1-git-send-email-daniel.kiper@oracle.com>
	<1533303598-13233-2-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1533303598-13233-2-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: mjg59@cavan.codon.org.uk
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1098:0:80:1000:c:0:1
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
X-List-Received-Date: Fri, 03 Aug 2018 20:56:44 -0000

On Fri, Aug 03, 2018 at 03:39:54PM +0200, Daniel Kiper wrote:
> +++ b/grub-core/commands/i386/nthibr.c

Should this be a separate patch? It seems to be unrelated new 
functionality.

-- 
Matthew Garrett | mjg59@srcf.ucam.org

