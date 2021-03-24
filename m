Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lP19q-0001UZ-N0
	for mharc-grub-devel@gnu.org; Wed, 24 Mar 2021 06:54:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44286)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lP19p-0001S6-2G
 for grub-devel@gnu.org; Wed, 24 Mar 2021 06:54:37 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:51924)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lP19l-00066G-0s
 for grub-devel@gnu.org; Wed, 24 Mar 2021 06:54:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1616583270;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3kJaFJ5F/POWhWbYYueU9BLniyb8W9eZ6wCPnXGHVVU=;
 b=GYqmtNszX1ch3UQsOxRksxZTaapruFoMRXHUun4jqgqI25Atc7QBDnSftqRoozv/CJH6KI
 8RXxiIFe9LzpK0D1eMOuNS4h99dYX74FyZWux024slUUPojPCzkfvpzYkKORFtDefBEN2c
 5pMwToiDUemS3JXGoAsf2tzGrRX75i0=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-495-75YRtmyrMzCs5sIGM-UgiQ-1; Wed, 24 Mar 2021 06:54:28 -0400
X-MC-Unique: 75YRtmyrMzCs5sIGM-UgiQ-1
Received: by mail-ej1-f70.google.com with SMTP id sa29so735497ejb.4
 for <grub-devel@gnu.org>; Wed, 24 Mar 2021 03:54:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=3kJaFJ5F/POWhWbYYueU9BLniyb8W9eZ6wCPnXGHVVU=;
 b=cIFTQTg4W0M14cJVJqZJO9niHub103C2KmQMDN/mJFh1qjuI8Jqlk7X4i8X1Zztw+W
 /dxzuPBHIfQ8xKPsNhZvJ7/Gr1bcaRApzMxDkg4n6D8NZcdBSdH2+WYFYinVyLalI5pA
 gwVmqoiwh23WMWIU9PqO6jOSxjF1+k+YHIVjy1wsYGYdCdyvvezgU08/uZvZ6A1sNZ+r
 z3CknJwiRnP3MJAfPvkeGy5nfVzdlO5bUzt0Q8YgEw63W7wSuABpsYxgThQiBnD+qomd
 Kj6gUA2ug9/fXcipx9s5WqtFgT2sVLwCY7S8I8Q9k0/qqO1Gxl8IqnUWZtbm+adPaiHo
 zZ3w==
X-Gm-Message-State: AOAM531agYPq1XhrkB/dAjclrixrnZyMIYKmaptxFBbSUVnMffnkb7XC
 4hh1TI8CnnjL1vwkEg2t8G0nZf/cTEHHWonWVnnE1eixzR19rr4hVCsJFwR1ofr6k6EV0igLwn1
 p6cpQ5TzpfD4=
X-Received: by 2002:a17:906:b846:: with SMTP id
 ga6mr2941940ejb.542.1616583267877; 
 Wed, 24 Mar 2021 03:54:27 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwjNaLQ5T4ZEGXFRGpxQ6UaaXH0NiX0/7SNae+0a+xnYILfpc8CFnqsPfcJy1bYe0zARSUKNw==
X-Received: by 2002:a17:906:b846:: with SMTP id
 ga6mr2941929ejb.542.1616583267726; 
 Wed, 24 Mar 2021 03:54:27 -0700 (PDT)
Received: from andromeda.lan (ip4-46-39-172-19.cust.nbox.cz. [46.39.172.19])
 by smtp.gmail.com with ESMTPSA id dg26sm942104edb.88.2021.03.24.03.54.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 24 Mar 2021 03:54:27 -0700 (PDT)
Date: Wed, 24 Mar 2021 11:54:25 +0100
From: Carlos Maiolino <cmaiolino@redhat.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, javierm@redhat.com
Subject: Re: [PATCH 0/2] Enable bigtime feature for xfs driver
Message-ID: <20210324105425.vem5wohp76jaj2tx@andromeda.lan>
References: <20210323132959.1594989-1-cmaiolino@redhat.com>
 <20210323180901.jovj6ccyxxk3ekpf@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <20210323180901.jovj6ccyxxk3ekpf@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=216.205.24.124; envelope-from=cmaiolino@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 24 Mar 2021 10:54:37 -0000

On Tue, Mar 23, 2021 at 07:09:01PM +0100, Daniel Kiper wrote:
> Hey Carlos,
> 
> On Tue, Mar 23, 2021 at 02:29:57PM +0100, Carlos Maiolino wrote:
> > Hello.
> > First, my apologies if I messed up with code styling here somehow, it's the
> > first time I send a patch to grub.
> >
> > This series enable grub's xfs driver to recognize new xfs's feature bigtime,
> > which aims to fix the y2038 timestamps problems.
> 
> Thank you for your patches. Sadly we are in code freeze stage before
> release. So, your patch set does not count as a release material at this
> point. I will take a look at it after release. Sorry for the inconvenience.
> 

Thanks Daniel. I don't know much about grub schedule, thanks for letting me
know.

> Daniel
> 

-- 
Carlos


