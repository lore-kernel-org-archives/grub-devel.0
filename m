Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C6090CA0EFA
	for <grub-devel@archiver.kernel.org>; Fri, 22 Aug 2025 01:21:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upGSv-00066X-M8; Thu, 21 Aug 2025 21:21:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1upGSu-00066J-Bu
 for grub-devel@gnu.org; Thu, 21 Aug 2025 21:21:12 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1upGSs-0004y4-Bn
 for grub-devel@gnu.org; Thu, 21 Aug 2025 21:21:12 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-45a15fd04d9so17869525e9.1
 for <grub-devel@gnu.org>; Thu, 21 Aug 2025 18:21:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755825668; x=1756430468; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=SENh1Xhg15vNIdVmQMn+p8xqZW5F4qA0xTY86WXtnoc=;
 b=O5mfZndN/bpnwHBdhrHU+x8y5cbFWJLHjSYcQqm3Gi2hA+5IwzgH6upVV5Qopmmbti
 BTHEj4AFNGsS8h2ANrntYc+9y5GwxU9CJfYtMcUH8aeVJjrb+nRui1+/pGno3oR86Hi0
 HGkNZuRo8A49rnn++PY2o8qty4Biqda1YvczWY1sc1RLw1900zaxQYkjIIrz30b9UWWI
 GTtPzDVXs9UTg9tx3lEBO/D+fZKPPzmVjhL+fGpmCUCoie5Qhq9cmzUh6bu2vnEwy+fV
 47dWpWeARalkZOvzG+GKRMd99m91DtaQaEBCVYFMKsOfOcOkEjX0JxTx1lj4WnlzelQW
 pzvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755825668; x=1756430468;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SENh1Xhg15vNIdVmQMn+p8xqZW5F4qA0xTY86WXtnoc=;
 b=sFURHAbNB7mA+gh/f2TwxwMz8dAnGQdQSws8x5GuL4M6gXOXNG+vozMhhBRxtddvAG
 IfY+04J1Qh5p0bDnH68hHbxxx9zFKbiRues6wpniYJrhPN85IP6KDizVrvdFtQ38jl4C
 xbIE2Ut0cx3SPCXbd4jnmwyQJ3jzLY5BKPhbUNcD2WwGtWEfu7G9/w0u0nJXYvSkZz/D
 TDfqTU3Jag4KWr+NFnw7JjJrbJjxaVyxeGSzeSlHN/xXppE5aLQSHuOawsmVRdPa6C65
 DpQaibJgTUMDdzBBZMWk9o8b41oO92xAvY1XqZcdV/3lH60YM4Cfgw3lsSxjusfFcKPW
 IZFg==
X-Gm-Message-State: AOJu0YymCeTopcHpimy05D15N6XMa9a6ozGnDCe//IunkPkP19zTVzVb
 B8kZ0jmnBCXrmDoGfrknil48cFL3v8bP2nlE5VECEg08gAtxddeQYvbwH2lUix7DFjQ=
X-Gm-Gg: ASbGncvWTAqHCTm/v2rUTXrqY7+m9pFSsM+IrUQsrAscdiMF7x1DhCMhr2ME7tuPTBT
 LcxkORHFHqNWaFbAlm5mJTjGX2iZanenJAVvSD8vS5XbomzQaXK4G1a/0/j/UA95HigyIZ8nU53
 V4gpvHor67mUPRvn5ujOCyvLi0eRzwKVFIz+s/SOn/vtacl1/G6+m8mZkHhFhu8GZCJTVgSTExG
 fSxSqa+tdHDfW2EHqPKwNSU+HEqeNh/B+gOAqV7rouXfNkEGNKYSMO+pxVKhdvjJhpQ8KCbPX3I
 RJywq6AW/zPWAAOKfMGkNbMEOMJP4OQGGWXXFkewy/OqtNgueELOyFS3WWaZJW5IVGOSrmodQaD
 I0lY8WOX27XszvR09/R2WwAG93eGCjFGTvOv12HWLrnK4rU3V5l1jNA==
X-Google-Smtp-Source: AGHT+IGUj9Tsa1FytH05C6P4rtxC8PxvvLar+iVimU3Q8Z1lN8I7aD92wqK6a2SDZzZRZMn3de8JEg==
X-Received: by 2002:a05:6000:2482:b0:3c3:5406:12b7 with SMTP id
 ffacd0b85a97d-3c4b10ff1d9mr3825227f8f.31.1755825667791; 
 Thu, 21 Aug 2025 18:21:07 -0700 (PDT)
Received: from GaryLaptop (111-240-144-117.dynamic-ip.hinet.net.
 [111.240.144.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-245ed33db66sm67384155ad.28.2025.08.21.18.21.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Aug 2025 18:21:07 -0700 (PDT)
Date: Fri, 22 Aug 2025 09:21:03 +0800
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2 1/9] util/import_gcry: Import kdf.c for Argon2
Message-ID: <5hlcm56aqc3ve5z5gyjgkerogd46atd556j6pmheaembumsx2z@obpcga5xu5y6>
References: <20250806071630.23984-1-glin@suse.com>
 <20250806071630.23984-2-glin@suse.com>
 <CAEaD8JO8HLqSOKyyHHf69r0LO1w+C-eTAs-V1b-_vJ_is9Wodw@mail.gmail.com>
 <CAEaD8JOoZ0M+9iu_H7Q4U9QyQg2nGbY8rw_BgOBbmP1em1cyRw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JOoZ0M+9iu_H7Q4U9QyQg2nGbY8rw_BgOBbmP1em1cyRw@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMjEsIDIwMjUgYXQgMDY6NDA6MzJQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gPgo+ID4KPiAKPiBGZXcgY29tbWVudHMsIG90aGVyd2lz
ZSBsb29rcyBnb29kCj4gPgo+ID4+Cj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8
Z2xpbkBzdXNlLmNvbT4KPiA+PiAtLS0KPiA+PiAgdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDI4ICsr
KysrKysrKysrKysrKysrKysrKysrKysrLS0KPiA+PiAgMSBmaWxlIGNoYW5nZWQsIDI2IGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPj4KPiA+PiBkaWZmIC0tZ2l0IGEvdXRpbC9pbXBv
cnRfZ2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKPiA+PiBpbmRleCAwODZiZGU3N2MuLjVi
MjRlNDA0MSAxMDA2NDQKPiA+PiAtLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5Cj4gPj4gKysrIGIv
dXRpbC9pbXBvcnRfZ2NyeS5weQo+ID4+IEBAIC0xNDYsNyArMTQ2LDcgQEAgd2l0aCBjb2RlY3Mu
b3BlbiAob3MucGF0aC5qb2luIChjaXBoZXJfZGlyX291dCwKPiA+PiAiY3J5cHRvLmxzdCIpLCAi
dyIsICJ1dGYtOCIpIGFzCj4gPj4gICAgICAgICAgICAgIGNobG9nID0gIiVzJXM6IFJlbW92ZWRc
biIgJSAoY2hsb2csIGNobG9nbmV3KQo+ID4+ICAgICAgICAgICAgICBjb250aW51ZQo+ID4+ICAg
ICAgICAgICMgVE9ETzogU3VwcG9ydCBLREYKPiA+Pgo+ID4gUGxlYXNlIHVwZGF0ZSB0aGUgY29t
bWVudAo+ID4KT2ssIEknbGwgdXBkYXRlIHRoZSBjb21tZW50IGFzICJUT0RPOiBTdXBwb3J0IHNj
cnlwdCBLREYiCgo+ID4+IC0gICAgICAgIGlmIHJlLm1hdGNoIChyIihrZGZcLmN8c2NyeXB0XC5j
KSQiLCBjaXBoZXJfZmlsZSk6Cj4gPj4gKyAgICAgICAgaWYgcmUubWF0Y2ggKHIiKHNjcnlwdFwu
YykkIiwgY2lwaGVyX2ZpbGUpOgo+ID4+ICAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzOiBSZW1v
dmVkXG4iICUgKGNobG9nLCBjaGxvZ25ldykKPiA+PiAgICAgICAgICAgICAgY29udGludWUKPiA+
PiAgICAgICAgICAjIFRPRE86IFN1cHBvcnQgY2hhY2hhMjAgYW5kIHBvbHkxMzA1Cj4gPj4gQEAg
LTMxMyw2ICszMTMsMTYgQEAgd2l0aCBjb2RlY3Mub3BlbiAob3MucGF0aC5qb2luIChjaXBoZXJf
ZGlyX291dCwKPiA+PiAiY3J5cHRvLmxzdCIpLCAidyIsICJ1dGYtOCIpIGFzCj4gPj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgY2hsb2duZXcgPSAiJXMgJXMiICUgKGNobG9nbmV3
LCBjaG1zZykKPiA+PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBuY2ggPSBUcnVl
Cj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb250aW51ZQo+ID4+ICsgICAgICAg
ICAgICAgICAgICAgICAgICBlbGlmIHJlLm1hdGNoCj4gPj4gKCJfZ2NyeV9rZGZfc2VsZnRlc3R8
Y2hlY2tfb25lfF9nY3J5X2tkZl9wa2RmMnxfZ2NyeV9rZGZfZGVyaXZlfG9wZW5wZ3BfczJrfGJh
bGxvbl9jb250ZXh0X3NpemV8YmFsbG9vbl8qfHBybmdfYWVzXyp8b25lc3RlcF9rZGZfKnxoa2Rm
Xyp8eDk2M19rZGZfKiIsCj4gPj4gbGluZSkgaXMgbm90IE5vbmUgYW5kIGNpcGhlcl9maWxlID09
ICJrZGYuYyI6Cj4gPj4KPiA+IEhlcmUgc2hvdWxkIGJlIGEgbmV3IFRvZG8gZm9yIHN1cHBvcnRp
bmcgb3RoZXIgS0RGLgpTdXJlLiBXaWxsIGFkZCBhIFRPRE8gaGVyZS4KCkdhcnkgTGluCgo+ID4K
PiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2tpcCA9IDEKPiA+PiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGZuYW1lID0gcmUubWF0Y2ggKCJbYS16QS1aMC05X10qIiwKPiA+
PiBsaW5lKS5ncm91cCAoKQo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2htc2cg
PSAiKCVzKTogUmVtb3ZlZC4iICUgZm5hbWUKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGlmIG5jaDoKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjaGxvZ25l
dyA9ICIlc1xuICAgICAgICVzIiAlIChjaGxvZ25ldywKPiA+PiBjaG1zZykKPiA+PiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGVsc2U6Cj4gPj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgY2hsb2duZXcgPSAiJXMgJXMiICUgKGNobG9nbmV3LCBjaG1zZykKPiA+PiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBuY2ggPSBUcnVlCj4gPj4gKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBjb250aW51ZQo+ID4+ICAgICAgICAgICAgICAgICAgICAgICAgICBl
bHNlOgo+ID4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZncud3JpdGUgKGhvbGRsaW5l
KQo+ID4+ICAgICAgICAgICAgICAgICAgICAgIG0gPSByZS5tYXRjaCAoIiMgKmluY2x1ZGUgPCgu
Kik+IiwgbGluZSkKPiA+PiBAQCAtNDM5LDcgKzQ0OSw3IEBAIHdpdGggY29kZWNzLm9wZW4gKG9z
LnBhdGguam9pbiAoY2lwaGVyX2Rpcl9vdXQsCj4gPj4gImNyeXB0by5sc3QiKSwgInciLCAidXRm
LTgiKSBhcwo+ID4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbmNoID0gVHJ1ZQo+ID4+
ICAgICAgICAgICAgICAgICAgICAgICAgICBjb250aW51ZQo+ID4+Cj4gPj4gLSAgICAgICAgICAg
ICAgICAgICAgbSA9IHJlLm1hdGNoIChyIigoc3RhdGljICk/Y29uc3QgY2hhciggfClcKnxzdGF0
aWMKPiA+PiBjb25zdCBnY3J5X21kX3NwZWNfdCBcKnwoc3RhdGljICk/Z3BnX2Vycl9jb2RlX3R8
Z3BnX2Vycm9yX3R8dm9pZHwoc3RhdGljCj4gPj4gKT9pbnR8KHN0YXRpYyApP3Vuc2lnbmVkIGlu
dHwoc3RhdGljICk/Z2NyeV9lcnJfY29kZV90fHN0YXRpYwo+ID4+IGdjcnlfbXBpX3R8c3RhdGlj
IHZvaWR8dm9pZHxzdGF0aWMgZWxsaXB0aWNfY3VydmVfdCkgKiQiLCBsaW5lKQo+ID4+ICsgICAg
ICAgICAgICAgICAgICAgIG0gPSByZS5tYXRjaCAociIoKHN0YXRpYyApP2NvbnN0IGNoYXIoIHwp
XCp8c3RhdGljCj4gPj4gY29uc3QgZ2NyeV9tZF9zcGVjX3QgXCp8KHN0YXRpYyApP2dwZ19lcnJf
Y29kZV90fGdwZ19lcnJvcl90fHZvaWR8KHN0YXRpYwo+ID4+ICk/aW50fChzdGF0aWMgKT91bnNp
Z25lZCBpbnR8KHN0YXRpYyApP2djcnlfZXJyX2NvZGVfdHxzdGF0aWMKPiA+PiBnY3J5X21waV90
fHN0YXRpYyB2b2lkfHZvaWR8c3RhdGljIGVsbGlwdGljX2N1cnZlX3R8c3RhdGljIHU2NHxzdGF0
aWMKPiA+PiBzaXplX3QpICokIiwgbGluZSkKPiA+PiAgICAgICAgICAgICAgICAgICAgICBpZiBu
b3QgbSBpcyBOb25lOgo+ID4+ICAgICAgICAgICAgICAgICAgICAgICAgICBob2xkID0gVHJ1ZQo+
ID4+ICAgICAgICAgICAgICAgICAgICAgICAgICBob2xkbGluZSA9IGxpbmUKPiA+PiBAQCAtNTc1
LDYgKzU4NSwyMCBAQCB3aXRoIGNvZGVjcy5vcGVuIChvcy5wYXRoLmpvaW4gKGNpcGhlcl9kaXJf
b3V0LAo+ID4+ICJjcnlwdG8ubHN0IiksICJ3IiwgInV0Zi04IikgYXMKPiA+PiAgICAgICAgICAg
ICAgICAgICAgICBjb25mLndyaXRlICgifTtcblxuIikKPiA+PiAgICAgICAgICAgICAgICAgICAg
ICBpZiBuY2g6Cj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgIGNobG9nID0gIiVzJXNcbiIg
JSAoY2hsb2csIGNobG9nbmV3KQo+ID4+ICsgICAgICAgICAgICAgICAgZWxpZiBjaXBoZXJfZmls
ZSA9PSAia2RmLmMiOgo+ID4+ICsgICAgICAgICAgICAgICAgICAgIG1vZGZpbGVzID0gWyJrZGYu
YyJdCj4gPj4gKyAgICAgICAgICAgICAgICAgICAgaWYgbW9kbmFtZSBpbiBleHRyYV9maWxlczoK
PiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgbW9kZmlsZXMgKz0gZXh0cmFfZmlsZXNbbW9k
bmFtZV0KPiA+PiArICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgibW9kdWxlID0ge1xu
IikKPiA+PiArICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBuYW1lID0gJXM7XG4i
ICUgbW9kbmFtZSkKPiA+PiArICAgICAgICAgICAgICAgICAgICBmb3Igc3JjIGluIG1vZGZpbGVz
Ogo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBjb21tb24gPQo+
ID4+IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIvJXM7XG4iICUgc3JjKQo+ID4+ICsgICAgICAg
ICAgICAgICAgICAgICAgICBjb25mdXRpbC53cml0ZSAoIiAgY29tbW9uID0KPiA+PiBncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8lcztcbiIgJSBzcmMpCj4gPj4gKyAgICAgICAg
ICAgICAgICAgICAgY29uZi53cml0ZSAoIiAgY2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpJztcbiIp
Cj4gPj4gKyAgICAgICAgICAgICAgICAgICAgY29uZi53cml0ZSAoIiAgY3BwZmxhZ3MgPSAnJChD
UFBGTEFHU19HQ1JZKSc7XG4iKQo+ID4+ICsgICAgICAgICAgICAgICAgICAgIGNvbmYud3JpdGUg
KCJ9O1xuXG4iKQo+ID4+ICsgICAgICAgICAgICAgICAgICAgIGlmIG5jaDoKPiA+PiArICAgICAg
ICAgICAgICAgICAgICAgICAgY2hsb2cgPSAiJXMlc1xuIiAlIChjaGxvZywgY2hsb2duZXcpCj4g
Pj4gICAgICAgICAgICAgICAgICBlbGlmIGlzYyBhbmQgY2lwaGVyX2ZpbGUgbm90IGluIGV4dHJh
X2ZpbGVzX2xpc3Q6Cj4gPj4gICAgICAgICAgICAgICAgICAgICAgcHJpbnQgKCJXQVJOSU5HOiBD
IGZpbGUgaXNuJ3QgYSBtb2R1bGU6ICVzIiAlCj4gPj4gY2lwaGVyX2ZpbGUpCj4gPj4gICAgICAg
ICAgICAgICAgICAgICAgb3MucmVtb3ZlIChvdXRmaWxlKQo+ID4+IC0tCj4gPj4gMi40My4wCj4g
Pj4KPiA+PiBSZWdhcmRzCj4gPiBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbwo+ID4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
