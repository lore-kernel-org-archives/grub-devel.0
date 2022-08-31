Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTNtI-0005uC-BQ
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2022 09:36:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59834)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=235a90a2b=benh@amazon.com>)
 id 1oTH46-0006EZ-KH
 for grub-devel@gnu.org; Wed, 31 Aug 2022 02:19:07 -0400
Received: from smtp-fw-6001.amazon.com ([52.95.48.154]:61261)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=235a90a2b=benh@amazon.com>)
 id 1oTH44-0003l3-2n
 for grub-devel@gnu.org; Wed, 31 Aug 2022 02:19:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazon201209;
 t=1661926744; x=1693462744;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=6ZSjwRV3lE2p7R5HxPKSkHDYs0a785HVi5MfsbHvWH8=;
 b=ucwD0z5JEpozEvJw8Br2qS01+sTMwccUS6GnL2XVSCy5/R+iPQ7h9cOl
 6xwox0sXZjIyvfjmw9J2gKjhZHdfx+BYvTPuX5QQA7D9iV++YAjGDpCZ0
 +fsQ1fm5AcTXgXqWUzo24PurQUAYypo6jfkx3a6hiFOl1gbRuuFdeDcqS c=;
Received: from iad12-co-svc-p1-lb1-vlan2.amazon.com (HELO
 email-inbound-relay-iad-1e-54c9d11f.us-east-1.amazon.com) ([10.43.8.2])
 by smtp-border-fw-6001.iad6.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Aug 2022 06:18:48 +0000
Received: from EX13MTAUWA001.ant.amazon.com
 (iad12-ws-svc-p26-lb9-vlan2.iad.amazon.com [10.40.163.34])
 by email-inbound-relay-iad-1e-54c9d11f.us-east-1.amazon.com (Postfix) with
 ESMTPS id E0D59C0315; Wed, 31 Aug 2022 06:18:47 +0000 (UTC)
Received: from EX19D021UWA004.ant.amazon.com (10.13.139.67) by
 EX13MTAUWA001.ant.amazon.com (10.43.160.118) with Microsoft SMTP Server (TLS)
 id 15.0.1497.38; Wed, 31 Aug 2022 06:18:47 +0000
Received: from EX19D021UWA002.ant.amazon.com (10.13.139.48) by
 EX19D021UWA004.ant.amazon.com (10.13.139.67) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1118.9; Wed, 31 Aug 2022 06:18:47 +0000
Received: from EX19D021UWA002.ant.amazon.com ([fe80::451a:f171:e742:d57d]) by
 EX19D021UWA002.ant.amazon.com ([fe80::451a:f171:e742:d57d%5]) with
 mapi id 15.02.1118.009; Wed, 31 Aug 2022 06:18:47 +0000
From: "Herrenschmidt, Benjamin" <benh@amazon.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: "peterz@infradead.org" <peterz@infradead.org>,
 "development@efficientek.com" <development@efficientek.com>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v2 0/3] term/serial: Add PCI-serial device support
Thread-Topic: [PATCH v2 0/3] term/serial: Add PCI-serial device support
Thread-Index: AQHYvQGHBNvjRhUDQEKnVm2AKE5cQg==
Date: Wed, 31 Aug 2022 06:18:47 +0000
Message-ID: <97b4a2e99341659b8b8f963d1c49a78d3f088b67.camel@amazon.com>
References: <20220826110142.966628595@alderlake.programming.kicks-ass.net>
In-Reply-To: <20220826110142.966628595@alderlake.programming.kicks-ass.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.43.161.172]
Content-Type: text/plain; charset="utf-8"
Content-ID: <D3CB6409500E6D4A8D7FC5A3E6188388@amazon.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
Precedence: Bulk
Received-SPF: pass client-ip=52.95.48.154;
 envelope-from=prvs=235a90a2b=benh@amazon.com; helo=smtp-fw-6001.amazon.com
X-Spam_score_int: -118
X-Spam_score: -11.9
X-Spam_bar: -----------
X-Spam_report: (-11.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 31 Aug 2022 09:36:22 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Aug 2022 06:19:07 -0000

T24gRnJpLCAyMDIyLTA4LTI2IGF0IDEzOjAxICswMjAwLCBwZXRlcnpAaW5mcmFkZWFkLm9yZyB3
cm90ZToNCj4gSGkhDQo+IA0KPiBBIHNtYWxsIGNvbGxlY3Rpb24gb2YgcGF0Y2hlcyB0aGF0IGFk
ZHMgUENJIHNlcmlhbCBzdXBwb3J0Lg0KPiANCj4gVGhlIGZpcnN0IHBhdGNoIGlzIGJ5IEdsZW5u
IGFuZCBhZGRzIEdSVUJfSEFTX1BDSSAtLSBpdCBpcyBpbmNsdWRlZCBzbyB0aGF0IGl0DQo+IGlz
IGEgY29tcGxldGUgcG9zdGluZy4NCj4gDQo+IFRoZSBzZWNvbmQgcGF0Y2ggaXMgdGhlIGFjdHVh
bCBQQ0kgc2VyaWFsIHN1cHBvcnQsIGFuZCB0aGUgbGFzdCBwYXRjaCBhIGNsZWFudXANCj4gcmVx
dWVzdGVkIGJ5IEdsZW5uLg0KPiANCj4gTXVjaCB0aGFua3MgdG8gR2xlbm4gZm9yIGFsbCB0aGUg
ZmVlZGJhY2sgc28gZmFyLg0KDQpBaCBmdW4gISBJIGhhdmUgb2xkIHBhdGNoZXMgSSB3YXMgYWJv
dXQgdG8gcmV2aXZlICh3ZSBjYXJyeSB0aGVtIGluDQpBbWF6b24gTGludXgpIHRoYXQgYWRkIFNQ
Q1Igc3VwcG9ydCBhbmQgTU1JTyBzdXBwb3J0IGZvciBvdXIgTU1JTyBQQ0kNClVBUlRzIG9uIG1l
dGFsIGluc3RhbmNlcy4NCg0KQ2hlZXJzLA0KQmVuLg0K

