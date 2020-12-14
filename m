Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kolKu-00026O-18
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2020 05:44:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46468)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1kolKs-00023n-IP
 for grub-devel@gnu.org; Mon, 14 Dec 2020 05:44:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:35022)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1kolKq-0003s2-UM
 for grub-devel@gnu.org; Mon, 14 Dec 2020 05:44:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1607942647;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZAib7DFwDWihrDZLpMdd0gaiPJ0TWMlLwS8DS2W2j48=;
 b=VBp2ohCQdPuYOId5z2sdLq7FkTy+d0q93eQJdrbbchFQNT63YMNJQ5T12sqrd5osAPmzyR
 W/muVmOQlSOeO6n0NKKReEn2aMcBysKZgUEi/8kfjoFVdAru41y5tqSBsGC+aVIgdVxtCa
 SVLJSC6zth68PMGtnuV9i19+MoBVYgw=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-371-tFP60trUOPKwsKX_R2qWyg-1; Mon, 14 Dec 2020 05:44:06 -0500
X-MC-Unique: tFP60trUOPKwsKX_R2qWyg-1
Received: by mail-wm1-f72.google.com with SMTP id s185so2032153wme.0
 for <grub-devel@gnu.org>; Mon, 14 Dec 2020 02:44:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=ZAib7DFwDWihrDZLpMdd0gaiPJ0TWMlLwS8DS2W2j48=;
 b=n6SBWjBZJ5HjuNydlRJqLXBXEyqts24NXxcUyoh2wnD7r+avXrJV8GJ7E+zinmwog5
 01cU52jEN2lgJ39dybl8XhLt9V1sQkCFnPPI6XyKb64K/qrU+Ppq65+SbZWr5SUslxbh
 IekfBiUUowmHThSEBkxY/7peetQDWsONrAZvAK53sjtQ63GMquYI/1p3CgGO3qd4BnDW
 /7pzeCGO+xIm3sN+oY8u4Z78VlzqhkN8bf3qvcusrV3E/UCikWXIE9QUcn+Hkza+hMD1
 GdrEwuCI6MhwRCo4Tnid1cFBnsU3Y0yMTASNxv+SkD5LwPX3O5kYXFzQ7HGwp65m6I5r
 zRdA==
X-Gm-Message-State: AOAM530rD7KuDWMU8TRgUlyaS20X+bPqHuwhB67DUykhOwBGdVr3Yz62
 Wa03oft8c+bnTEJzyh7jd4GTrXyNagrga8rKJVCJW1sxYmCa141B5t3hgbB2muOo4WQi+6pgSgc
 ljPK830Az8l8=
X-Received: by 2002:a1c:7f52:: with SMTP id a79mr26850403wmd.157.1607942644848; 
 Mon, 14 Dec 2020 02:44:04 -0800 (PST)
X-Google-Smtp-Source: ABdhPJzEtZTKSYOhoIjfQPE8+uhO2zrgk3t2tZLTpmwQ6LI3q0Elo0gOuWlnienklDN3IutLesgtVw==
X-Received: by 2002:a1c:7f52:: with SMTP id a79mr26850390wmd.157.1607942644685; 
 Mon, 14 Dec 2020 02:44:04 -0800 (PST)
Received: from [192.168.1.58] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id c10sm31215485wrb.92.2020.12.14.02.44.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2020 02:44:03 -0800 (PST)
Subject: Re: [PATCH] at_keyboard: Fix keyboards that report IBM PC AT scan
 codes
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Renaud Metrich <rmetrich@redhat.com>
References: <20201106134816.1202249-1-javierm@redhat.com>
 <8546ac2a-2a89-9fc2-3f6e-2aa27b56267f@redhat.com>
 <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
From: Javier Martinez Canillas <fmartine@redhat.com>
Message-ID: <bc333ba9-7404-cded-8a22-5e3b4c5088e3@redhat.com>
Date: Mon, 14 Dec 2020 11:44:02 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOxYrqF04UCeV+GVP9qsQi4KH5FCMfwQYiYah5vP_4xFQ@mail.gmail.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=fmartine@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=fmartine@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 14 Dec 2020 10:44:10 -0000

Hello Vladimir,

On 12/11/20 3:08 PM, Vladimir 'phcoder' Serbinenko wrote:
> On Fri, Dec 4, 2020 at 5:53 AM Renaud Métrich <rmetrich@redhat.com> wrote:
>>
>> Hi,
>>
>> Testing the proposed patch on my old Asus N53SN in Legacy failed: as soon as at_keyboard is selected, the keys are corrupted and it's impossible to do anything.
>>
>> Digging into this, it appears that query_mode() returns 2 (so set2 needs to be used), but in fact internally the keycode are the ones expected by set1.
> 
> This is because the patch doesn't take into account that controller is
> in "translate" mode.
> @Javier Martinez Canillas : Can you make your patch check whether
> KEYBOARD_AT_TRANSLATE is set ?
>

Thanks a lot for you feedback. Renaud is working on a new patch that
takes this into account and will post to the mailing list after doing
some testing on the machines that where having the problem.

Best regards,
Javier


