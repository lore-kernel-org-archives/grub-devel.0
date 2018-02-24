Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epXs0-0003m9-UE
	for mharc-grub-devel@gnu.org; Sat, 24 Feb 2018 06:20:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pushbx@38.de>) id 1epXrw-0003jV-AU
	for grub-devel@gnu.org; Sat, 24 Feb 2018 06:19:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pushbx@38.de>) id 1epXrs-0006LS-A9
	for grub-devel@gnu.org; Sat, 24 Feb 2018 06:19:56 -0500
Received: from mail.38.de ([81.209.249.38]:50552)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pushbx@38.de>) id 1epXrr-0006KG-Uk
	for grub-devel@gnu.org; Sat, 24 Feb 2018 06:19:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=38.de;
	s=mail; 
	h=Content-Transfer-Encoding:Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:Cc:References:To:Subject;
	bh=NBfiOS7Dl5u7rPlhNzmXspjBRSll3fFqERnLtjYTrAA=; 
	b=lVMx7zyC7fqK5c+5+TWrWgm1vxjrduKywW8T4fNToAgGzR8DL5594YvatMGMsyEdoR6H2u70BaDjgQ5bNJqbsWBINDN342z09JzVWwT/zZp6eCPDEV7JiEbrbRPv9zR/cgU+56IQBDREleHJJarLB22rH7TkxyfIXXgKI+ecfY8=;
Received: from x59cc9b8b.dyn.telefonica.de ([89.204.155.139]
	helo=[192.168.1.3])
	by mail.38.de with esmtpsa (TLSv1:DHE-RSA-AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <pushbx@38.de>)
	id 1epXro-0008M0-S2; Sat, 24 Feb 2018 12:19:48 +0100
Subject: Re: [PATCH v2] chainloader: Fix wrong break condition (must be AND
	not, OR)
To: grub-devel@gnu.org
References: <988affe0-639c-de2c-67be-0d3f5cff7509@38.de>
	<20180220170119.GC29532@router-fw-old.local.net-space.pl>
	<20180223220558.GJ29566@router-fw-old.local.net-space.pl>
Cc: Daniel Kiper <dkiper@net-space.pl>
From: "C. Masloch" <pushbx@38.de>
Message-ID: <7db786fe-d538-4275-2b1e-5fa7928faa24@38.de>
Date: Sat, 24 Feb 2018 12:19:49 +0100
MIME-Version: 1.0
In-Reply-To: <20180223220558.GJ29566@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x [fuzzy]
X-Received-From: 81.209.249.38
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
X-List-Received-Date: Sat, 24 Feb 2018 11:19:57 -0000

On at 2018-02-23 23:05 +01:00, Daniel Kiper wrote:
> Applied!
> 
> FYI, this is last time when I sent commit confirmation.
> If I send one in the future then this will be rather
> exception than rule. So, if you receive my reviewed-by
> and patch is not committed in a week or two then it means
> that it fallen into abyss and you have to ping me.
> 
> Have a nice weekend,
> 
> Daniel

Thanks, I'll keep that in mind.

Regards,
ecm

