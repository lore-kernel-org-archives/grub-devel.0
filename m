Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZxxO-00066S-HE
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2021 11:43:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZxxN-00066E-LL
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:43:01 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:41936)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZxxK-000540-VM
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:43:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619192578;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rSfJrL1NKCOiacCO5l3ETWlSGePez2Voh7zPIlMPPiQ=;
 b=Pal8XXKb8iYj7QryDVNKTayz+5MqN34ax9gKc9axmYoI/hRapQIZRyqN6Z+Bhx3qnxX7b5
 yawaFnAoeqcyu0hNoFUFg9uUlzJma2LHDEo6ZxEOWL0dXYOyFYJHv4lYDAALRr4xy3Ru9r
 H3X5UiYYKCnRXeCZBOCEfqf/pfLn0tA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-592-LVBRcFeRPJKhQ869HY9m6g-1; Fri, 23 Apr 2021 11:42:56 -0400
X-MC-Unique: LVBRcFeRPJKhQ869HY9m6g-1
Received: by mail-wm1-f70.google.com with SMTP id
 z135-20020a1c7e8d0000b02901297f50f20dso2392833wmc.0
 for <grub-devel@gnu.org>; Fri, 23 Apr 2021 08:42:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=rSfJrL1NKCOiacCO5l3ETWlSGePez2Voh7zPIlMPPiQ=;
 b=c4/jdADjjPJJgTPiV42JW1l6cxnTFOoNvFSrFpiZi4qBmNKkBnGVT+3mcyE9csjsIl
 dLLQSxICIrazFxDT/o6jgfMlBaVWLwzW6oWf+Moe9seNElC8o2l6LVwA8fN8sYn+7QtB
 exCUZLfUWEhL50TTkAN3hKhmkWE6DoEpHoIta3rhTPhJ07bqLMd6s2NAx0yilVtYxpA+
 KYLwIIgMtG6mD9sA2tKlWk40sxVxoNAfa1jtj2Q2gMrhgQO5sbA2vjsoPDMcjy0ps/B2
 SvoXS8ke+IWjP2dfEmY5EFn8FhI4trsxDr5evWlBSpTSs+XvWAfjAA+kpSZhFPSkyABA
 PJUw==
X-Gm-Message-State: AOAM533OoItP7149VVV7OjiBw/N9YW+oGCJRR26wPC/glbM3A9yWljG1
 GYUrIRMCX+a9D+qlYeNF+WRGdWGPLF0kRimZyssKyc9hkAelDw69Lpd+pP6IYrDSj/0pM2Ygiog
 Ine05z1VjMoo=
X-Received: by 2002:a05:6000:1b0e:: with SMTP id
 f14mr5713112wrz.250.1619192574959; 
 Fri, 23 Apr 2021 08:42:54 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzWesUQ8SwT5JGjbMj7BG6p/VvVwoLhHhkNgZoY1iIxjKwOUUvbtZaPvOwa/zBwnbzrjptjvQ==
X-Received: by 2002:a05:6000:1b0e:: with SMTP id
 f14mr5713097wrz.250.1619192574804; 
 Fri, 23 Apr 2021 08:42:54 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id z66sm12258279wmc.4.2021.04.23.08.42.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 23 Apr 2021 08:42:54 -0700 (PDT)
Subject: Re: [PATCH 2.06 RELEASE 1/3] i18n: Format large integers before the
 translation message - take 2
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: phcoder@gmail.com
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
 <20210414154813.11103-2-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <c178cb5f-831e-a413-75e1-62b5077d9a4e@redhat.com>
Date: Fri, 23 Apr 2021 17:42:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <20210414154813.11103-2-daniel.kiper@oracle.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 23 Apr 2021 15:43:01 -0000

On 4/14/21 5:48 PM, Daniel Kiper wrote:
> This is an additional fix which has been missing from the commit 837fe48de
> (i18n: Format large integers before the translation message).
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
Looks good to me.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


