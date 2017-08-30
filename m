Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dn2f4-0007yg-QB
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 09:04:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dn2ez-0007uf-Kc
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:04:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dn2ey-0002Jb-Sg
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:03:57 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:37596)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dn2ey-0002JL-Kb
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:03:56 -0400
Received: by mail-wm0-x229.google.com with SMTP id u26so10175307wma.0
	for <grub-devel@gnu.org>; Wed, 30 Aug 2017 06:03:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=Kw9bEnA1F90PgC2IflnfTZyfx46orLnyI9H9zeF/biE=;
	b=Jp1lYIE203yI9jito4+wfLnBVsZbQFapHriNBq7aHZYr5SOtZ0VRGXFjVNAXUZWGGh
	Wh5MTr5J2OIfBBQVeLd/GKfZlHz/7Q74IcQtkxyXU2q02t7VYIzRUdbPG0TzgtX9QKP1
	ZLJDWfQbTORVuuRZhxEM/nObFxiBY5fZdxCds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=Kw9bEnA1F90PgC2IflnfTZyfx46orLnyI9H9zeF/biE=;
	b=nUbo3wYoes8LleAG3crmBc75IIRrFWnX015eG6hHtXyxEL5h5LAbLoiBx8qtOY51/Z
	C4spmGpq6rhCQqv4Nac4/VLRQCU3p+AaoaxThHPsMWqQnCWL5uHXu9qAr/OPyqhVGbn7
	kH1iq80OGxU41iT7M7IyUXbYTPjRN+8GZLNiKO0Ci6DGMiSUjJoFGQ/zC8xGaV2bFLvL
	i8KL9HS9O3tq/CrUhQw2o0ajmfyFJNjQAqiqwFU1lSFN0pVClNnlw+MyM6OVieMEdcJ3
	aZnnhSGRfD9i7YkGcaoU9OdEJAMA8tALk7qKIjjN7+hTlfPXbFl96sQYxHx6/WslDyDA
	HKoQ==
X-Gm-Message-State: AHYfb5jQKjS+hMexsQdcSs6RvmFVFxTnuxf/kzD2f+ldSuNgg1FHAIAm
	GBsgJKp5pyF3qsyV
X-Received: by 10.28.54.158 with SMTP id y30mr1256082wmh.30.1504098235496;
	Wed, 30 Aug 2017 06:03:55 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	m136sm1787907wmb.23.2017.08.30.06.03.54
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 30 Aug 2017 06:03:54 -0700 (PDT)
Date: Wed, 30 Aug 2017 14:03:52 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org, elliott@hpe.com,
	mchang@suse.com, phcoder@gmail.com
Subject: Re: [PATCH v5 2/2] efi: Free malloc regions on exit
Message-ID: <20170830130352.kh4do53ez6o2qvsg@bivouac.eciton.net>
References: <20170829192648.55830-1-agraf@suse.de>
	<20170829192648.55830-3-agraf@suse.de>
	<20170830121159.GB25272@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170830121159.GB25272@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Wed, 30 Aug 2017 13:04:02 -0000

On Wed, Aug 30, 2017 at 02:11:59PM +0200, Daniel Kiper wrote:
> On Tue, Aug 29, 2017 at 09:26:48PM +0200, Alexander Graf wrote:
> > +{
> > +  grub_efi_boot_services_t *b;
> > +  struct efi_allocation *alloc;
> > +  grub_efi_status_t status;
> > +
> > +  b = grub_efi_system_table->boot_services;
> > +  status = efi_call_3 (b->allocate_pool, GRUB_EFI_LOADER_DATA,
> > +                           sizeof(*alloc), (void**)&alloc);
> > +  if (status == GRUB_EFI_SUCCESS)
> > +    {
> > +      alloc->next = efi_allocated_memory;
> > +      alloc->start_addr = address;
> > +      alloc->pages = pages;
> > +      efi_allocated_memory = alloc;
> > +    }
> > +  else
> > +      grub_printf ("Could not malloc memory to remember EFI allocation. "
> > +                   "Exiting grub2 won't free all memory.\n");
> 
> s/grub2/GRUB2/

Well, GRUB. Grub2 is a distro-ism.
We shouldn't have to update individual message strings when we bump
revisions.

/
    Leif

