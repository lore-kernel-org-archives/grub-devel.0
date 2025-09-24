Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24083CAC5A5
	for <grub-devel@archiver.kernel.org>; Wed, 24 Sep 2025 02:30:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1FGP-0005iq-OE; Tue, 23 Sep 2025 22:29:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v1FGN-0005iJ-FO
 for grub-devel@gnu.org; Tue, 23 Sep 2025 22:29:47 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v1FGF-0006na-F5
 for grub-devel@gnu.org; Tue, 23 Sep 2025 22:29:47 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3f0ae439b56so3371956f8f.3
 for <grub-devel@gnu.org>; Tue, 23 Sep 2025 19:29:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1758680968; x=1759285768; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=NDPOqnxYRhr9yTyst0qKKhpW3i85k+m04vpie8GvoMo=;
 b=NHWgPtocsP9E11uLlZoI3hL1sNB5s78ixfhFLros0xNeX1TMpQWaWkaAFXTBxkzp/j
 wKpgtua0pzR6pbx6D+YyjCS2y+PpGsxXSClZ4SM7uKhepTCGCl6gSTv3Me6JVoeA6Wtp
 O7yNNBSsDPwmvmZGBr5Ifd+HaY/M4Q9DUMYvvfgJv7rTg57XqP91TIaW4fEtEycWdKN+
 eBEWgsLcXoKGGskwVgIFO6X0KQVLHyMjWHqsw76lrZIfS69PXGQWlMUT1I+ijnVwgtZ+
 DvRDbwAmhDRJgp8WIB9RF94vwp/1VqVWI29jrPSNjknoz5opIYu8yPzEGAlltXd21uH/
 EsKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758680968; x=1759285768;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=NDPOqnxYRhr9yTyst0qKKhpW3i85k+m04vpie8GvoMo=;
 b=GJjMUSg/AymTVlCGKOqWD87h3elqrkKtHMWDSuWMwvLLTt/41rPAWCTttPsuZsUfH3
 gn8NOMyvqxgz5WxFL2bkUFIk7hBN/OwbYXGCiVZPql6kh4BE5V8jRx7qdDf6sxCtV37T
 o4lDniTTKNiCO5o/z8ICb2m+erOLwdxgBhbk5uNWJcCwHatGUTS7yZAc6YmJKspSpejY
 ZNiNHZGZj7fxdfqCtkdF5q5AvslrvtPzQLUnHIU4hdJ6VNUZ9j0xGWVuFzd4WWYR66lw
 oZovA/k5ZXluyrErJrdmipVAeWVflLNnv5COutCvXYo94zPsX3pAv2gB62BhqU4idAxh
 pU4w==
X-Gm-Message-State: AOJu0Yxt2BZoo6JGJ7ZUOydEPjYu6wAE4KqqzQoBM4BPgAiWZ6258hrI
 PgGXYx4H3Uld/fpb5k3BVrakRVptJsA55rgRvqgnSGjQmzDTBbcZU1P7+RB8a8tMYRk=
X-Gm-Gg: ASbGncuy/zYiJhuu+xax0qZfz8NO1h1MWRTDT4QZ0sp9J1nB1BugIvcIgwbtNHA1NeP
 Ci8aH+Ugy0nDtV9UfC+5QYF9rPIf+M34F7RWVyk8ZsG4d07yBSmzAIeoOAxGNZjAaQyjk7Bo/jk
 6rY9Rk7L/XGkTpBLvbiY3Xblhn8qj6E7UuRkmaBs5tu9zKOMZ3uAsZuZLNTiJDfYNihcaK9R0/R
 XOcY0R46ndzrwpoK7hmq6fC9J/eRU/ie4QSTBR5QqfxQJCbpZZXB2HqR0YUAQoty4l8ije3wPhX
 iWpHSo2hKoY2AC4B+emMDe4BxGbvCSaPM4gFrRZgHlrl0ig9oq1EEcDmYvksDRZ//bNTHHX2Lpj
 iQ7lcqiPvUp/J07mo3zv8nm2d+IFKWjMlhl0KJxpmi3xjut+xMAcp5LlybzrKxV+U4jzt6+2y7A
 jc7yNpHTMz56cXTmk=
X-Google-Smtp-Source: AGHT+IEu6gMvfm7iL6n94r2HzhigQz3OjSOPSzrLIy1/pp+JvWVpwrmBa0eG4ZyNd5RJCpkckJ4iiw==
X-Received: by 2002:a05:6000:2010:b0:3f4:5bda:271a with SMTP id
 ffacd0b85a97d-405c3e2771fmr3685293f8f.6.1758680968538; 
 Tue, 23 Sep 2025 19:29:28 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1119-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1119:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-77cfc2473d0sm16557494b3a.27.2025.09.23.19.29.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 23 Sep 2025 19:29:27 -0700 (PDT)
Date: Wed, 24 Sep 2025 10:29:25 +0800
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v2 4/9] util/grub-editenv: wire set_variables to optional
 fs_envblk
Message-ID: <otfel5bjefrqchouao6usylpogzpecahukyosir7hcwrri4ufk@uk5wi3q7kj2u>
Mail-Followup-To: Avnish Chouhan <avnish@linux.ibm.com>, 
 grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, 
 Daniel Kiper <daniel.kiper@oracle.com>
References: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
 <1104d0ab4db1fff449129f11a64babf2@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1104d0ab4db1fff449129f11a64babf2@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org, ngompa13@gmail.com,
 mlewando@redhat.com, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBTZXAgMTcsIDIwMjUgYXQgMTA6Mzg6MTdQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0wOS0xNSAxNDozOSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcg
d3JvdGU6Cj4gPiBNZXNzYWdlOiAxCj4gPiBEYXRlOiBNb24sIDE1IFNlcCAyMDI1IDE3OjA4OjQz
ICswODAwCj4gPiBGcm9tOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gPiBUbzog
VGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gPiBDYzog
TmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiwJTWFydGEgTGV3YW5kb3dza2EKPiA+IAk8
bWxld2FuZG9AcmVkaGF0LmNvbT4KPiA+IFN1YmplY3Q6IFtQQVRDSCB2MiA0LzldIHV0aWwvZ3J1
Yi1lZGl0ZW52OiB3aXJlIHNldF92YXJpYWJsZXMgdG8KPiA+IAlvcHRpb25hbCBmc19lbnZibGsK
PiA+IE1lc3NhZ2UtSUQ6IDwyMDI1MDkxNTA5MDg0OC4xMzE5MzctNS1tY2hhbmdAc3VzZS5jb20+
Cj4gPiAKPiA+IFRoaXMgcGF0Y2ggY2hhbmdlcyBzZXRfdmFyaWFibGVzIHNvIHRoYXQgaXQgY2Fu
IHVzZSBhbiBleHRlcm5hbAo+ID4gZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBvbmUgaXMgcHJlc2Vu
dC4gVGhlIHZhcmlhYmxlIG5leHRfZW50cnkgaXMKPiA+IHdyaXR0ZW4gaW50byB0aGUgZXh0ZXJu
YWwgYmxvY2ssIGVudl9ibG9jayBpcyB0cmVhdGVkIGFzIHJlYWQgb25seSwgYW5kCj4gPiBhbGwg
b3RoZXIgdmFyaWFibGVzIGFyZSB3cml0dGVuIGludG8gdGhlIG5vcm1hbCBmaWxlIGJhc2VkIGVu
dmJsay4KPiA+IAo+ID4gQSBjbGVhbnVwIHN0ZXAgaXMgYWRkZWQgdG8gaGFuZGxlIGNhc2VzIHdo
ZXJlIEdSVUIgYXQgcnVudGltZSB3cml0ZXMKPiA+IHZhcmlhYmxlcyBpbnRvIHRoZSBleHRlcm5h
bCBibG9jayBiZWNhdXNlIGZpbGUgYmFzZWQgdXBkYXRlcyBhcmUgbm90Cj4gPiBzYWZlIG9uIGEg
Y29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRyZnMuIEZvciBleGFtcGxlLCB0aGUK
PiA+IHNhdmVkZWZhdWx0IGNvbW1hbmQgY2FuIHVwZGF0ZSBzYXZlZF9lbnRyeSwgYW5kIG9uIEJ0
cmZzIEdSVUIgd2lsbCBwbGFjZQo+ID4gdGhhdCB1cGRhdGUgaW4gdGhlIGV4dGVybmFsIGJsb2Nr
IGluc3RlYWQgb2YgdGhlIGZpbGUgZW52YmxrLiBJZiBhbgo+ID4gb2xkZXIgY29weSByZW1haW5z
IGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhlIG5ld2VyCj4gPiB2
YWx1ZSBmcm9tIHRoZSBmaWxlIGVudmJsayB3aGVuIEdSVUIgZmlyc3QgbG9hZHMgdGhlIGZpbGUg
YW5kIHRoZW4KPiA+IGFwcGxpZXMgdGhlIGV4dGVybmFsIGJsb2NrIG9uIHRvcCBvZiBpdC4gVG8g
YXZvaWQgdGhpcywgd2hlbmV2ZXIgYQo+ID4gdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0aGUgZmls
ZSBlbnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKPiA+IGV4dGVybmFsIGJsb2NrIGlz
IGRlbGV0ZWQuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA1NSArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwg
NTMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL3V0
aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWItZWRpdGVudi5jCj4gPiBpbmRleCAyNmE4MWQy
ZDAuLmQ0N2FkZWI1ZSAxMDA2NDQKPiA+IC0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+ICsr
KyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+IEBAIC0zOTQsMTIgKzM5NCwzMyBAQCBmc19lbnZi
bGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKQo+ID4gICAgZmNsb3NlIChmcCk7Cj4gPiAg
fQo+ID4gCj4gPiArc3RydWN0IHZhcl9sb29rdXBfY3R4IHsKPiA+ICsgIGNvbnN0IGNoYXIgKnZh
cm5hbWU7Cj4gPiArICBib29sIGZvdW5kOwo+ID4gK307Cj4gPiArCj4gPiArc3RhdGljIGludAo+
ID4gK3Zhcl9sb29rdXBfaXRlciAoY29uc3QgY2hhciAqdmFybmFtZSwgY29uc3QgY2hhciAqdmFs
dWUgX19hdHRyaWJ1dGVfXwo+ID4gKCh1bnVzZWQpKSwgdm9pZCAqaG9va19kYXRhKQo+ID4gK3sK
PiA+ICsgIHN0cnVjdCB2YXJfbG9va3VwX2N0eCAqY3R4ID0gKHN0cnVjdCB2YXJfbG9va3VwX2N0
eCAqKWhvb2tfZGF0YTsKPiAKPiBIaSBNaWNoYWVsLAo+IAo+IE1pc3NpbmcgYSBzcGFjZSBiZWZv
cmUgImhvb2tfZGF0YTsiCgpPSy4gSSdsbCBwdXQgYSBzcGFjZSB0aGUgY2FzdCBvcGVyYXRvci4K
ClRoYW5rcywKTWljaGFlbAoKPiAKPiBUaGFuayB5b3UhCj4gCj4gUmVnYXJkcywKPiBBdm5pc2gg
Q2hvdWhhbgo+IAo+ICoqKioKPiAKPiBSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2
bmlzaEBsaW51eC5pYm0uY29tPgo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
