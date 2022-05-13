Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npNX5-0005CE-Vb
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 01:08:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32880)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1npNX3-0005Al-HN
 for grub-devel@gnu.org; Fri, 13 May 2022 01:08:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:48922)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1npNX0-0006Kk-Ja
 for grub-devel@gnu.org; Fri, 13 May 2022 01:08:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1652418480;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wLI3TRDMF09bFd9nfd3PrPxVY3gxDTNiwoJ9cElZhyk=;
 b=MhAqbwbB7qvOHoVfzej3NWy5KbtupLUS5DY5htisep3woqnmow622Dcv7i2AmQ52dQi42A
 P77yN7/mmf/cpFHGK6bjcyqiA3TRyX20a9y9R2iZ85TulYGGJUSyOo19TAuyUkd/yhrUi+
 pT1seb1Lm7nlfbC0Gkyq53cRjB47zJE=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-223-HUD78eYrNp2Z4btmFjiNnQ-1; Fri, 13 May 2022 01:07:56 -0400
X-MC-Unique: HUD78eYrNp2Z4btmFjiNnQ-1
Received: from smtp.corp.redhat.com (int-mx01.intmail.prod.int.rdu2.redhat.com
 [10.11.54.1])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 720D1811E78;
 Fri, 13 May 2022 05:07:56 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.193.188])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 1FDC0400E87B;
 Fri, 13 May 2022 05:07:56 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id A6CE61800D4D; Fri, 13 May 2022 07:07:54 +0200 (CEST)
Date: Fri, 13 May 2022 07:07:54 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 0/2] Add efitextmode command
Message-ID: <20220513050754.jjjo6nhouiyvx3qc@sirius.home.kraxel.org>
References: <cover.1652324591.git.development@efficientek.com>
MIME-Version: 1.0
In-Reply-To: <cover.1652324591.git.development@efficientek.com>
X-Scanned-By: MIMEDefang 2.84 on 10.11.54.1
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 13 May 2022 05:08:06 -0000

On Wed, May 11, 2022 at 10:07:33PM -0500, Glenn Washburn wrote:
> This patch add the efitextmode command which is used for showing all
> available text output modes and setting a specific mode. Its basically the
> equivalent of the EFI Shell's "mode" command and its output looks similar.
> The main difference is that its shows the mode number in the listing and
> takes a mode number when setting the mode. As a convenience it can take
> arguments "min" or "max" to set to the minimum or maximum mode.
> 
> Glenn
> 
> Glenn Washburn (2):
>   efi: Add efitextmode command for getting/setting the text mode
>     resolution
>   docs: Add documentation for the efitextmode command

Looks sane to me, works fine on OVMF.

Reviewed-by: Gerd Hoffmann <kraxel@redhat.com>
Tested-by: Gerd Hoffmann <kraxel@redhat.com>

take care,
  Gerd


