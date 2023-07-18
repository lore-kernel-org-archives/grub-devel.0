Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qLjuE-0000ah-VH
	for mharc-grub-devel@gnu.org; Tue, 18 Jul 2023 08:34:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qLjuC-0000aN-IA
 for grub-devel@gnu.org; Tue, 18 Jul 2023 08:34:16 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qLju9-0002Am-KO
 for grub-devel@gnu.org; Tue, 18 Jul 2023 08:34:16 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-98502b12fd4so120328066b.1
 for <grub-devel@gnu.org>; Tue, 18 Jul 2023 05:34:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1689683650; x=1690288450;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to;
 bh=a2wDe07klCCtGNCsMVGhLBYAlL6b7zoytXn+iRMl8vU=;
 b=cnSepAg2yqQbU2eWJxmsgzbzJ4rmCE0vkDSEDlQQhp+oEcngHbacCSHvlO2hqnATR4
 HoE8uSmjt/oSuNremT1qugEypMLDqRXod/ld/PjZRERgxFVcKQq20n5YcuplHlVErp+N
 1/dNjQ/MKjntckibDAXkCcCWtv7JzJGddZ2MaBnrSz9bWvRs4mvrBALYbx5grxElFZA/
 eYKRfIjHcZzvrId2sVlwldlVMbxb9f73CRJV3na0/KGKmtDrjxIspsW/N4YKsmKcl4gl
 KPNGL9wvjubhheOFBpv3L6+QI1m0DT0tM5mXhIW/00JoQHLirKGRwJECPGzgV0KGW8cC
 pIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689683650; x=1690288450;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=a2wDe07klCCtGNCsMVGhLBYAlL6b7zoytXn+iRMl8vU=;
 b=YHz/IPbTufX/Nv9J1FizT9XgJ6/Lynf+D/Gr+ms9ap67NxL3zJUR1VnwUQIQNDG5kE
 o3ZyDW9EFPd9T5c6VdJ652RH3/pKURQX9bv29T25H25knHwQwkhzG6CexxMKf2/Q3XUn
 imsw2M32cyx/trQjGlKtv2NS2YUXidqeOCsEaz2eObfTUeciALyIuHQIakaQWaE4u6m8
 KR287mI5z4RjG67hxIS3izao6gkDekBBBPWdANDSjBIaSp4eMJalrG1SCoySGUxVaRZ5
 ZaOgrM+t2kkwA5VRFKzo1sXuS09d5F9k+K+Wmro7Fk+AmDmC59qI3i/rinOBIJ1j76J7
 G4UQ==
X-Gm-Message-State: ABy/qLahPbYfjTn4dUvxkFdri3ULWeE2lzxOPRZ2OtYeHK2S+/I29VNc
 9aWzi+98lrusmFUOgzXnavu6wluOKSynDmY3
X-Google-Smtp-Source: APBJJlEDOahBfFcBK4K8qdQlvwG1r4VziGlTfWLYJmYUuOC6lfdkZKGKcHQUP8Ym1jAjoGg10byNJg==
X-Received: by 2002:a17:906:739c:b0:988:815c:ba09 with SMTP id
 f28-20020a170906739c00b00988815cba09mr6506235ejl.4.1689683650004; 
 Tue, 18 Jul 2023 05:34:10 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 b11-20020a1709063f8b00b009944e955e19sm978086ejj.30.2023.07.18.05.34.09
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 18 Jul 2023 05:34:09 -0700 (PDT)
Message-ID: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
Date: Tue, 18 Jul 2023 14:34:08 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, de-DE
To: grub-devel@gnu.org
From: Tobias Powalowski <tobias.powalowski@googlemail.com>
Subject: bli module inclusion gives me just black screen on real hardware
Autocrypt: addr=tobias.powalowski@googlemail.com; keydata=
 xsBNBE4j2kMBCADIc5H8FTVyhxTV1ucwPYD16xFm2ksvoIxRqUU60OJSoUIN14J9aUrpa226
 P1MDnuUnnYeOq4OEP+N1I+CyfhhdldfaXMS5weEILDrWNSYof5R3y4gHc5cqTdoxqcw8VO4n
 9WDS9bYh2y8hXOutKpij+DKmdG7TD71dBIu3pIFACsTmN990LDzTdBn1gznmBHU3qEnYy6YN
 V62t9hHTh8I3i1Qty0diLfLXhHkmEP2hdZ2hAW8qkxXPSAgqzcij6bqzXaIEtPIPZq9g5yLI
 N5jq1zprSZ7rxkjYw9nRl/C0OYWzB2Fu8h4kwK9ay+Kb7uyVs8W+13kfPp/23akLKc1nABEB
 AAHNNFRvYmlhcyBQb3dhbG93c2tpIDx0b2JpYXMucG93YWxvd3NraUBnb29nbGVtYWlsLmNv
 bT7CwNIEEwEIAIYFgmLJeDkECwkIBwkQdx32Yn7faB9HFAAAAAAAHgAgc2FsdEBub3RhdGlv
 bnMuc2VxdW9pYS1wZ3Aub3Jn3lzsTJodXa4iAHOuS+AXVbfyQcYAgueL7KMTfXCdJUIDFQgK
 BBYCAwECF4ACGwMCHgEWIQRbfj+3G38QMpocA6t3HfZift9oHwAAnccH/3shtmvo0UJ6jYNM
 V3s4GCZTvtTNMt2wPWMcN+TfByFfju1Gp+JF08IlP20jSXtxe2A3tsUt30zUVa0vFRuJwcHW
 RMx3yvT9xpIHY0N6axkV8JdibCXIy2bPU7RtxgbpWlNzdzyYVrSPqROoHfZcd8n1HGb6//m3
 MHOJnGipO7gHn+pgzyLHRkcqAaSssH4vhnd7q1fIY+Nxi0Ct9xZ+ZiHPWfvKdU89IfzAGC8H
 5kou0Kqb7cW/WUaygDIom0Rhed1aG0BVK6ZpMajEb990Pe1/X0SzPtPzLQCEC70erSJ1dRLy
 bZmK9KkYvz1MG1m8lIRxw8VFoSNiIq3nD+whSJzOwE0ETiPaQwEIALiTKWbjLeBkbyfQ3Nqp
 3tTCGfGmsfAdP5YzZtI01pFq1PVYtsCO09Sitxlo37IukDBfIp1KvOpKCAOvDQvpCIYkMehq
 C8vrjmRxYVe2wjRe9QSQ3UNbVP4pEAUUe9jj3h+EDazwNkHBZUf8ps8p2CzBtezRXhDckBqp
 cacrpvOYsR1OWzV4ARu/QS/5HDzMzY75FL5ms08v4UXAM2kjV5wNMUl0silDwEB+oej5Piht
 xGrqCGTsDMHU3McLL1aNFuMKKyZixxaHnk9kPS/xwWd/KnCjLWUV8EtfGt0b1zOwSnPnMFgZ
 K5KEx2Tr9rXYGXRW/9Qt8LltwIAM8up2BbsAEQEAAcLAvgQYAQgAcgWCYsl4OQkQdx32Yn7f
 aB9HFAAAAAAAHgAgc2FsdEBub3RhdGlvbnMuc2VxdW9pYS1wZ3Aub3Jn5EnEZyR1I6mUNjYl
 r8+ud2+SBPaGL1bNdTTpNSBovKMCGwwWIQRbfj+3G38QMpocA6t3HfZift9oHwAAVggH/1cE
 NNnXQy73l3bjfpGPlPMdP7OEPOgrmHAPnSH8hKrcjm6KMFnwansP/MRmAsphHZ6eXKzuJM2t
 Xpoe42Ikp2QQC/fC6glCU3D8HTXciNXdRUYEbYoZIXxyYx+0F4GzoJqc5hpdno/8NjpbKbFj
 WCD4bjJJ/WC2d1LPuB0mz4njMaKOlLJMMJo4oAcTWGzVEiITF/nHagSoGS6bSBxF1QE36kTh
 pz0bVKfwlxgfCwLoqVHO8QMSZ8V7S1EhN2qd2PCOx1uRA95ShACh1UggbgqGGQRgGKnuRvZ2
 R+F5fiya9va1HLXsYfCbgX5HEAG3dcLteyNHLyuJuXnK4D+BuXM=
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 18 Jul 2023 12:34:16 -0000

Hi,

I tried to add the bli module to my standalone grub for my project. In 
qemu testing all is fine, if trying to boot it on real hardware gives me 
just a blank screen and game over.

Used grub version is 2.12rc1.

Any ideas?

thanks.

greetings

tpowa

-- 
Tobias Powalowski
Arch Linux Developer (tpowa)
https://www.archlinux.org
tpowa@archlinux.org

Archboot Developer
https://archboot.com

St. Martin-Apotheke
Herzog-Georg-Str. 25
89415 Lauingen
https://www.st-martin-apo.de
info@st-martin-apo.de


