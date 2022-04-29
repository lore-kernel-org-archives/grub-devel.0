Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nkJv6-00041h-A7
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2022 02:16:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nkJv4-00041T-SO
 for grub-devel@gnu.org; Fri, 29 Apr 2022 02:15:58 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:60190)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1nkJv1-0000xq-Bj
 for grub-devel@gnu.org; Fri, 29 Apr 2022 02:15:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1651212953;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=iih/hyuJLpf4elfzW14bfnvudMDya/IcMU3sT9xRr9A=;
 b=LNBMGIvvd9W8E0PbyoCyFHvJvpZ3t+N6VMbkDTAxN8DU99l/q32/fimBd9zNmXlbKhXEqh
 PT+qjIrlNsMogRTdMRjukY4QSCswTFEr+U5+CI4zlzBPN6sUNfYBUCaS9Bv953oPbCpSPS
 6ZEToycDkl7fqIIZcaq0nFX6D/Xe5D4=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-103-c2GK3DpXNX2rfv45am8gZw-1; Fri, 29 Apr 2022 02:15:51 -0400
X-MC-Unique: c2GK3DpXNX2rfv45am8gZw-1
Received: from smtp.corp.redhat.com (int-mx08.intmail.prod.int.rdu2.redhat.com
 [10.11.54.8])
 (using TLSv1.2 with cipher AECDH-AES256-SHA (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 3F8638E8CC1;
 Fri, 29 Apr 2022 06:15:51 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.39.192.13])
 by smtp.corp.redhat.com (Postfix) with ESMTPS id 02739C15D40;
 Fri, 29 Apr 2022 06:15:50 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 898B618003A5; Fri, 29 Apr 2022 08:15:49 +0200 (CEST)
Date: Fri, 29 Apr 2022 08:15:49 +0200
From: Gerd Hoffmann <kraxel@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Xu, Min M" <min.m.xu@intel.com>
Subject: Re: [PATCH V2] Enable TDX measurement to RTMR register
Message-ID: <20220429061549.lg3hrusgpj6y42ts@sirius.home.kraxel.org>
References: <20220314065222.897438-1-ken.lu@intel.com>
 <20220427143650.j63svkfufzucowl3@tomti.i.net-space.pl>
 <DM6PR11MB36744463AD0A3D072ECF5EC698FC9@DM6PR11MB3674.namprd11.prod.outlook.com>
MIME-Version: 1.0
In-Reply-To: <DM6PR11MB36744463AD0A3D072ECF5EC698FC9@DM6PR11MB3674.namprd11.prod.outlook.com>
X-Scanned-By: MIMEDefang 2.85 on 10.11.54.8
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
X-List-Received-Date: Fri, 29 Apr 2022 06:15:59 -0000

  Hi,

> But I am thinking how about align with the definition in UEFI now
> https://github.com/tianocore/edk2/blob/d372ab585a2cdc5348af5f701c56c631235fe698/MdePkg/Include/Protocol/CcMeasurement.h#L100.

It surely makes sense to update the uefi specs too.

> I will talk with UEFI owner to make same changes for Event[0] both in
> EFI and grub/shim together in future. Do you agree?

Given that grub manages it's own copy of the structs anyway (instead of
copying them over from edk2) I don't see a need to synchronize the
changes.  The struct layout doesn't change, so this doesn't break
compatibility.

take care,
  Gerd


