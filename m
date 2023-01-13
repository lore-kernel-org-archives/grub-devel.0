Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGSKJ-0004nj-2g
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 17:15:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGSKG-0004j9-Ft
 for grub-devel@gnu.org; Fri, 13 Jan 2023 17:15:04 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pGSKE-0005K6-RT
 for grub-devel@gnu.org; Fri, 13 Jan 2023 17:15:04 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-4d4303c9de6so153302927b3.2
 for <grub-devel@gnu.org>; Fri, 13 Jan 2023 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=3Lyd6an8cpWJ4EYT5CXR2HU4EpQRihAg/a2DnLrf7JA=;
 b=gykkOTXQu+3UxXIPUombTCMutip5Y6GRzgEsS/ZfPDxdSWtHZ4EVlWMq/VrImTnMPf
 SoPsD0yUyh2qFiSfUrldgUCzgHdXxNCHCY/ITKyp+a494FOpqL9shan1xGqqO0NsJGFQ
 10DKtw+6JEXeqrE2iQbu8SJGq/xKiDJ8DYnkBKdkobDgOn8KvE/n1VLQkgjgUFJz88x7
 +m7S4IKOLM41Kmbl/MDagcZM229ueuJSbbRM+vBHIYev+LCoqeIL79M64i06JEF8yhvp
 Cz4fcTSNhU8DaydfVv2SJD6L6BQECgYXyn9ozAohe1+ZfLtWS6x4YJ9WAz/1F+Pnx1do
 +mAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=3Lyd6an8cpWJ4EYT5CXR2HU4EpQRihAg/a2DnLrf7JA=;
 b=cRDioyG28/w4njELn/DIr1mRvSr/e2Zp32Rgmz+UVIz5TywCZnnQf0E7OLb95X2uWI
 6WEypX3cJDfyR50l2eH8Y91ZcUjWI921aCgIUZw+6mZitMWI11EA43rQVqUXMEf7a+DW
 68jqycI83Lp9FQ+toT+bM4pymEaAR7NCnhqfzWgAkObjFnILT+8QoTa+StkNQVBHrJDc
 4PTO0qJFVyc9LDmG0T/cZOftTxTtWx5YynzoH6ohv9iREfiRbU81zA9ddF4rRGA2vi3k
 l6pLj9WgptOTfCoIADCCWd4MLQdtlAFYat7AX6cV2Afn5t8XcybrMHfIUDOV9KZMFg38
 lVhA==
X-Gm-Message-State: AFqh2kr+LsQacZfpKqdfTNtoYpv4kY4IsjC0J7GIZIV3YYOy04Ay03RT
 EmYN3ZCqyATnGszihyxgqlytqv4LZ/uRG+rKi9INy04zEEM=
X-Google-Smtp-Source: AMrXdXthpniKDXRkpQyJnTt5oHXmMpFTVEzioE9VROI7HFnQ+c6M9/4lk2Al4v3fuIr+lQ1YsDSi0HWEmI/1PdTAQvU=
X-Received: by 2002:a05:690c:78a:b0:3c7:ef88:b857 with SMTP id
 bw10-20020a05690c078a00b003c7ef88b857mr2799185ywb.253.1673648101464; Fri, 13
 Jan 2023 14:15:01 -0800 (PST)
MIME-Version: 1.0
References: <20230112230510.1319896-1-development@efficientek.com>
 <20230112230510.1319896-4-development@efficientek.com>
In-Reply-To: <20230112230510.1319896-4-development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Jan 2023 23:14:49 +0100
Message-ID: <CAEaD8JMsXZMbWLe0Zgq32vZ2HbgJs5A-WqEyXbeLOw2+rd8Y-Q@mail.gmail.com>
Subject: Re: [PATCH 3/4] devmapper/getroot: Set up cheated LUKS2 cryptodisk
 mount from DM parameters
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=phcoder@gmail.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Jan 2023 22:15:04 -0000

> +              name = dm_tree_node_get_name (node);
> +              if (grub_strlen (name) == 0)
> +                grub_util_error (_("cannot get dm node name for grub dev `%s'"), grdev);

if (name[0] == '\0')
  ...

