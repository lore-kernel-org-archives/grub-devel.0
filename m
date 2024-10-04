Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A412ACF8843
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:42:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjVB-00019m-Ot; Fri, 04 Oct 2024 10:41:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV8-00018k-Oe
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:50 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV7-0006MK-18
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:50 -0400
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2D98140B06
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052906;
 bh=rhjycQFXPJcdKsdkcce3AbRIkiwhwI38vKls1F3YEP0=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=M5VWiSb7v5+kHwp1qOP+2MOsjlmld38CWaH5rnbZssjEwrS8pJLcMi9UjKfP8iCja
 uTd/mgLZChF50qJ7E93ZYAEI4KhcAi1tUy0lanAkQZaXjGeLs6zk85X3HoajMAHHCq
 vUoIZNXzEDpq558EeBW1STDymXnBH6q2Q2QP5fYEfKiyPsHqr4mPb9a/hCx+lZqb2w
 fNNN1GxNi61cmef2NFkUh/ge82N5sr3Ncb0Bnrw73x9qZvPfj/aPKOctCz3874q6Dv
 IFNfIWaudtVh/TZOLU+cvwBifd8oJfngHaCvKPD6bcYFFMJLzouZA2uj7NSeQcNfE6
 tdRByMoytLkzQ==
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5399548751eso1635641e87.1
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052900; x=1728657700;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rhjycQFXPJcdKsdkcce3AbRIkiwhwI38vKls1F3YEP0=;
 b=csaXheR25r8j/4AwLJO9M45uXWCBvey4xXOPDqxhEJUMZog9esDXfvhZMbZCArU66D
 7Yrn66G4feX+xus/6k/TJlIX5hEpJbLOb//W1u+GHXvG5kvxiEFUsop0FvAMO4UNUoMl
 9T4vtR4pp7QNK/mlVJnt7s9rDxWwt3+9uiC91ZzOT8au7MiHP+axpq5c6ouQf/11gBKC
 OG9a+f4TIA7AmhV3PqfurQFyKSmHAMPVr4Q0NczBARA58y4PBMFQBpKHvHWx4UfcRipM
 PwavriIJk3MY7cKri5OTHyyL7C7SuQcDtnhaIsuy6JEZB2eK5A10dOrxY5dYd6W+WYep
 +1/g==
X-Gm-Message-State: AOJu0Yz/OPAck+Bpqij6hWwkjiBxQijvdCBkOarZv9HxkqnNydMlpeqR
 e7Oe+xStkyI3+t2PLZNiEQ8Vhfh3YK2eUbC5jIyvsZ7KI6lBUn7jrV5lMZFNC3mgeszJOUyNelW
 qHe1HtdQ3MqK9x8UoFuvP1CZYHYCL8YzptpTBeZODEyddBt4mPwzGKDo1B5r2m7lydNsgl1Dy
X-Received: by 2002:a05:6512:ba5:b0:539:a353:279c with SMTP id
 2adb3069b0e04-539ab86b05amr1593818e87.28.1728052900374; 
 Fri, 04 Oct 2024 07:41:40 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHaGlGjvXFOe66ZhIij/nOrhYX9MabK5MHyo5Ago1Pd4JtFHND7aHOdi/2gVzqsuN9j61uA7A==
X-Received: by 2002:a05:6512:ba5:b0:539:a353:279c with SMTP id
 2adb3069b0e04-539ab86b05amr1593800e87.28.1728052899894; 
 Fri, 04 Oct 2024 07:41:39 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:39 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Robbie Harwood <rharwood@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: [PATCH v7 06/10] nx: set page permissions for loaded modules.
Date: Fri,  4 Oct 2024 15:41:28 +0100
Message-Id: <20241004144132.193965-7-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241004144132.193965-1-mate.kukri@canonical.com>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.146,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rm9yIE5YLCB3ZSBuZWVkIHRvIHNldCB3cml0ZSBhbmQgZXhlY3V0YWJsZSBwZXJtaXNzaW9ucyBv
biB0aGUgc2VjdGlvbnMKb2YgR1JVQiBtb2R1bGVzIHdoZW4gd2UgbG9hZCB0aGVtLgoKQWxsIGFs
bG9jYXRhYmxlIHNlY3Rpb25zIGFyZSBtYXJrZWQgcmVhZGFibGUuIEluIGFkZGl0aW9uLAotIFNI
Rl9XUklURSBzZWN0aW9ucyBhcmUgbWFya2VkIGFzIHdyaXRhYmxlLAotIGFuZCBTSEZfRVhFQ0lO
U1RSIHNlY3Rpb25zIGFyZSBtYXJrZWQgYXMgZXhlY3V0YWJsZS4KCldoZXJlIHJlbGV2YW50IGZv
ciB0aGUgcGxhZm9ybSwgdGhlIHRyYW1wIGFuZCBHT1QgYXJlYXMgYXJlIG1hcmtlZApub24td3Jp
dGFibGUuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+ClNp
Z25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgpTaWduZWQt
b2ZmLWJ5OiBMYXN6bG8gRXJzZWsgPGxlcnNla0ByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBK
YW4gU2V0amUtRWlsZXJzIDxqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1i
eTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9r
ZXJuL2RsLmMgfCA4OSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCA4OCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYyBiL2dydWItY29yZS9rZXJuL2RsLmMKaW5kZXgg
NWRjMTVmMDcwLi44NDA3MTRlMjcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2RsLmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwpAQCAtNjI3LDYgKzYyNyw5MiBAQCBncnViX2RsX3JlbG9j
YXRlX3N5bWJvbHMgKGdydWJfZGxfdCBtb2QsIHZvaWQgKmVoZHIpCiAgIHJldHVybiBHUlVCX0VS
Ul9OT05FOwogfQogCisvKiBPbmx5IGRlZmluZSB0aGlzIG9uIEVGSSB0byBzYXZlIHNwYWNlIGlu
IGNvcmUgKi8KKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1
Yl9kbF9zZXRfbWVtX2F0dHJzIChncnViX2RsX3QgbW9kLCB2b2lkICplaGRyKQoreworICB1bnNp
Z25lZCBpOworICBjb25zdCBFbGZfU2hkciAqczsKKyAgY29uc3QgRWxmX0VoZHIgKmUgPSBlaGRy
OworICBncnViX2Vycl90IGVycjsKKyNpZiAhZGVmaW5lZCAoX19pMzg2X18pICYmICFkZWZpbmVk
IChfX3g4Nl82NF9fKSAmJiAhZGVmaW5lZChfX3Jpc2N2KSAmJiBcCisgICFkZWZpbmVkIChfX2xv
b25nYXJjaF9fKQorICBncnViX3NpemVfdCBhcmNoX2FkZHJhbGlnbiA9IEdSVUJfRExfQUxJR047
CisgIGdydWJfYWRkcl90IHRnYWRkcjsKKyAgZ3J1Yl9zaXplX3QgdGdzejsKKyNlbmRpZgorCisg
IGZvciAoaSA9IDAsIHMgPSAoY29uc3QgRWxmX1NoZHIgKikgKChjb25zdCBjaGFyICopIGUgKyBl
LT5lX3Nob2ZmKTsKKyAgICAgICBpIDwgZS0+ZV9zaG51bTsKKyAgICAgICBpKyssIHMgPSAoY29u
c3QgRWxmX1NoZHIgKikgKChjb25zdCBjaGFyICopIHMgKyBlLT5lX3NoZW50c2l6ZSkpCisgICAg
eworICAgICAgZ3J1Yl9kbF9zZWdtZW50X3Qgc2VnOworICAgICAgZ3J1Yl91aW50NjRfdCBzZXRf
YXR0cnMgPSBHUlVCX01FTV9BVFRSX1I7CisgICAgICBncnViX3VpbnQ2NF90IGNsZWFyX2F0dHJz
ID0gR1JVQl9NRU1fQVRUUl9XIHwgR1JVQl9NRU1fQVRUUl9YOworCisgICAgICBmb3IgKHNlZyA9
IG1vZC0+c2VnbWVudDsgc2VnOyBzZWcgPSBzZWctPm5leHQpCisJaWYgKHNlZy0+c2VjdGlvbiA9
PSBzLT5zaF9pbmZvKQorCSAgYnJlYWs7CisKKyAgICAgIGlmICghc2VnKQorCWNvbnRpbnVlOwor
CisgICAgICBpZiAoc2VnLT5zaXplID09IDAgfHwgIShzLT5zaF9mbGFncyAmIFNIRl9BTExPQykp
CisJY29udGludWU7CisKKyAgICAgIGlmIChzLT5zaF9mbGFncyAmIFNIRl9XUklURSkKKwl7CisJ
ICBzZXRfYXR0cnMgfD0gR1JVQl9NRU1fQVRUUl9XOworCSAgY2xlYXJfYXR0cnMgJj0gfkdSVUJf
TUVNX0FUVFJfVzsKKwl9CisKKyAgICAgIGlmIChzLT5zaF9mbGFncyAmIFNIRl9FWEVDSU5TVFIp
CisJeworCSAgc2V0X2F0dHJzIHw9IEdSVUJfTUVNX0FUVFJfWDsKKwkgIGNsZWFyX2F0dHJzICY9
IH5HUlVCX01FTV9BVFRSX1g7CisJfQorCisgICAgICBlcnIgPSBncnViX3VwZGF0ZV9tZW1fYXR0
cnMgKChncnViX2FkZHJfdCkgc2VnLT5hZGRyLCBzZWctPnNpemUsCisJCQkJICAgc2V0X2F0dHJz
LCBjbGVhcl9hdHRycyk7CisgICAgICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisJcmV0dXJu
IGVycjsKKyAgICB9CisKKyNpZiAhZGVmaW5lZCAoX19pMzg2X18pICYmICFkZWZpbmVkIChfX3g4
Nl82NF9fKSAmJiAhZGVmaW5lZChfX3Jpc2N2KSAmJiBcCisgICFkZWZpbmVkIChfX2xvb25nYXJj
aF9fKQorICB0Z2FkZHIgPSBncnViX21pbiAoKGdydWJfYWRkcl90KSBtb2QtPnRyYW1wLCAoZ3J1
Yl9hZGRyX3QpIG1vZC0+Z290KTsKKyAgdGdzeiA9IGdydWJfbWF4ICgoZ3J1Yl9hZGRyX3QpIG1v
ZC0+dHJhbXBwdHIsIChncnViX2FkZHJfdCkgbW9kLT5nb3RwdHIpIC0gdGdhZGRyOworCisgIGlm
ICh0Z3N6KQorICAgIHsKKyAgICAgIHRnc3ogPSBBTElHTl9VUCAodGdzeiwgYXJjaF9hZGRyYWxp
Z24pOworCisgICAgICBpZiAodGdhZGRyIDwgKGdydWJfYWRkcl90KSBtb2QtPmJhc2UgfHwKKwkg
IHRnc3ogPiAoZ3J1Yl9hZGRyX3QpIC0xIC0gdGdhZGRyIHx8CisJICB0Z2FkZHIgKyB0Z3N6ID4g
KGdydWJfYWRkcl90KSBtb2QtPmJhc2UgKyBtb2QtPnN6KQorCXJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9CVUcsCisJCQkgICAiQlVHOiB0cnlpbmcgdG8gcHJvdGVjdCBwYWdlcyBvdXRzaWRl
IG9mIG1vZHVsZSAiCisJCQkgICAiYWxsb2NhdGlvbiAoXCIlc1wiKTogbW9kdWxlIGJhc2UgJXAs
IHNpemUgMHglIgorCQkJICAgUFJJeEdSVUJfU0laRSAiOyB0cmFtcC9HT1QgYmFzZSAweCUiIFBS
SXhHUlVCX0FERFIKKwkJCSAgICIsIHNpemUgMHglIiBQUkl4R1JVQl9TSVpFLAorCQkJICAgbW9k
LT5uYW1lLCBtb2QtPmJhc2UsIG1vZC0+c3osIHRnYWRkciwgdGdzeik7CisgICAgICBlcnIgPSBn
cnViX3VwZGF0ZV9tZW1fYXR0cnMgKHRnYWRkciwgdGdzeiwgR1JVQl9NRU1fQVRUUl9SIHwgR1JV
Ql9NRU1fQVRUUl9YLCBHUlVCX01FTV9BVFRSX1cpOworICAgICAgaWYgKGVyciAhPSBHUlVCX0VS
Ul9OT05FKQorCXJldHVybiBlcnI7CisgICAgfQorI2VuZGlmCisKKyAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7Cit9CisjZWxzZQorc3RhdGljIGdydWJfZXJyX3QKK2dydWJfZGxfc2V0X21lbV9hdHRy
cyAoZ3J1Yl9kbF90IG1vZCwgdm9pZCAqZWhkcikKK3sKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7
Cit9CisjZW5kaWYKKwogLyogTG9hZCBhIG1vZHVsZSBmcm9tIGNvcmUgbWVtb3J5LiAgKi8KIGdy
dWJfZGxfdAogZ3J1Yl9kbF9sb2FkX2NvcmVfbm9pbml0ICh2b2lkICphZGRyLCBncnViX3NpemVf
dCBzaXplKQpAQCAtNjczLDcgKzc1OSw4IEBAIGdydWJfZGxfbG9hZF9jb3JlX25vaW5pdCAodm9p
ZCAqYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSkKICAgICAgIHx8IGdydWJfZGxfcmVzb2x2ZV9kZXBl
bmRlbmNpZXMgKG1vZCwgZSkKICAgICAgIHx8IGdydWJfZGxfbG9hZF9zZWdtZW50cyAobW9kLCBl
KQogICAgICAgfHwgZ3J1Yl9kbF9yZXNvbHZlX3N5bWJvbHMgKG1vZCwgZSkKLSAgICAgIHx8IGdy
dWJfZGxfcmVsb2NhdGVfc3ltYm9scyAobW9kLCBlKSkKKyAgICAgIHx8IGdydWJfZGxfcmVsb2Nh
dGVfc3ltYm9scyAobW9kLCBlKQorICAgICAgfHwgZ3J1Yl9kbF9zZXRfbWVtX2F0dHJzIChtb2Qs
IGUpKQogICAgIHsKICAgICAgIG1vZC0+ZmluaSA9IDA7CiAgICAgICBncnViX2RsX3VubG9hZCAo
bW9kKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
