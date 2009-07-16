Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRTzz-0006V5-Py
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 12:39:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRTzy-0006U1-8H
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:39:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRTzt-0006Pe-Ju
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:39:57 -0400
Received: from [199.232.76.173] (port=33889 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRTzt-0006PW-Aq
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:39:53 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:39683)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRTzt-00024w-53
	for grub-devel@gnu.org; Thu, 16 Jul 2009 12:39:53 -0400
Received: by ewy17 with SMTP id 17so124542ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 09:39:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=h0IHjWJHQUCHwwAdZhxdrqadWOAlFrKB2m/IwBFouls=;
	b=vS3HwVLUe9dRTkmC4HcdqVnO/bKaqmCMXCoGLfOf3FsiwTHKs1E1fRerpCT8mg8tyG
	xFCNBZd8ehd9zt6cAuTvbRZ1kJMtvGfmM1uDSsLv0PIZPob4K8MjLyY7G3iCpgUhYL48
	ymTHWIdnjUniUSWQZ2yYooxtAtVbGY4m2v0Tw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=p4c4LxB8d6HIpBNw4J6d+P/WTE45yGI6JQ7HhCthBVa9BW81zgaGhqfkhk4T0BgDiI
	AF3mbYuGXPx5uJ+GjiK9c413DE3YNllmRMxhlcxXHkUj0yWC2t26ddbsngWriPgj2b/9
	OkYk4maTr+Ow/wlVoMY6vpLrTm+tCFGOa/mIA=
MIME-Version: 1.0
Received: by 10.210.57.3 with SMTP id f3mr11158808eba.91.1247762391975; Thu, 
	16 Jul 2009 09:39:51 -0700 (PDT)
In-Reply-To: <d7ead6de0906170634kdac6775h6f8c1c9322c8da0c@mail.gmail.com>
References: <d7ead6de0906170634kdac6775h6f8c1c9322c8da0c@mail.gmail.com>
Date: Thu, 16 Jul 2009 18:39:51 +0200
Message-ID: <d7ead6de0907160939t56a239e7u8fb309d7e483bb74@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] enable buildable targets by default
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Jul 2009 16:39:58 -0000

comitted

On Wed, Jun 17, 2009 at 3:34 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Hello. We often faced breakages of components which aren't enabled by
> default. So Robert Millan proposed to enable all buildable tagets by
> default. Here is an implementation. Additionally at the end of output
> it writes how exactly grub will be built for easier overview
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


