Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C41B1CCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 02:22:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIHXc-0006WW-5S; Sun, 09 Nov 2025 21:22:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIHXa-0006Vi-0a
 for grub-devel@gnu.org; Sun, 09 Nov 2025 21:21:58 -0500
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIHXY-0001jV-0v
 for grub-devel@gnu.org; Sun, 09 Nov 2025 21:21:57 -0500
Received: by mail-qv1-xf2f.google.com with SMTP id
 6a1803df08f44-880439c5704so20960686d6.1
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 18:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762741314;
 x=1763346114; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=4HXwgO6d6a/4vt2BhYd5T6leOSsLBtzGX/dsYx3n6D0=;
 b=fltmMbNSg5UKXkbK6+u55cDyREnaHmaxCYWy4g9zGMi/H/80kiMR+O6NFnI78uHuVO
 Im8udGV25D21rp+bPtN0jZCYM4fmG17APl53IAmKGOO+3OL1W3wGI4zYIgfQmieKvmEO
 Bb78SHqUsdribXGP/dlLZm2KxFKmX/dQgub0WYRbDaN1uSp5CNOQN1J9Lq4xVmylVcRR
 js042rWixu+buQjiRmb8L6ciTV2uDtnwbs6vP0jpg82YsX8VCYWDwmckkuDveSHr8cZ0
 l2Mpv7C2JhZGyTaZpZb2D5zh4JJ722e1RT4aOPWPWOWWlFpFO31ISOasDs+5eQjfl7tp
 088A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762741314; x=1763346114;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4HXwgO6d6a/4vt2BhYd5T6leOSsLBtzGX/dsYx3n6D0=;
 b=uenKN7s/OdyjbpeP56AQPTW1WM9Z9jAPdFXswHRUYwS/8uMj48bZVxweNCzp4vBHM6
 bkCTnOVioGQdlNs9PcByFbWmwgjp35+Zn1ud+QFODjrh253UjPX/sT8JsZkuV3JiLaFf
 OytSQfRszwpvSafOTCYJ0euDccNpvrY32ZfYLiLIJmToVPYefWeo+kVgAZXJ4cfD6Kw2
 YH4Z/LAKEIMIuxaomhMcvZ0dTe6ql6wOj/D7LUmAFUQ5cNMBjgA45J501jq7rhKZBD0v
 3IgXePlC+//uuUPm/fAjsTNc3lxg8P6l4qeueEYf7okfy68UnElfZUeOprif9dn5SLLH
 o+tw==
X-Gm-Message-State: AOJu0YyXxOhY8f0UpCY9Sg1zH6n55zpaVbmczaPUptQO6XkXSaH7HwxF
 3Jo71vnyTXWhz/aGcTpgKFu09SNoeUt5YB3+OK4NL62IjILWnmDQLs6pK1OMpURsUZ9iUffkCBn
 Lias=
X-Gm-Gg: ASbGnctNbOSDXH4VpuKfADflDtsLsG11vbq3YMeufnadqGWTs5HbZRJ5JehswcRz19t
 UnAAvAdSxd6sZMt29SWH/UkBGWca8/pDpEZuMLu//WSmtg3SilYGH7mB512Z8h4vAVrS7Se/l1w
 g+EbCI/N+EsHTMcRVRvXB+QQW0sJZvL75Murru/Yv2K9KpM4DZriZfBs13HsD/NtdXlBmOvpwp/
 R46D94rxkydCuyYjav2cdlYnunKuDraH7fiMq8lquqbyTEYaN4suoPhup1z2Zfm6ymoAGDxkAdw
 0OZFpSA1//Xahlfk9HZuOPzD8yyYJgHXYGlkvEz0eRGepKCSBacOp5Y2P2UJr44y8/CttBsrRwZ
 hqGG5rKvzLLfniU7XLxQ4JhEyE6+LwjocG+QP0JCFSLZyf4ct/EkihIl+TilfPZo647S+EPI4+H
 swB5CJBAmqYPjgANoVToM=
X-Google-Smtp-Source: AGHT+IH6rYJDNx3Mic+aXEYBj6iLelO8JML3TAveWpeVQqYNPCB7X2A969oKtY0rzr/se5agg89xcA==
X-Received: by 2002:a05:6214:cc4:b0:721:7a6a:b703 with SMTP id
 6a1803df08f44-882386e3624mr91249686d6.53.1762741314268; 
 Sun, 09 Nov 2025 18:21:54 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-882389ae9b4sm42712716d6.27.2025.11.09.18.21.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 18:21:54 -0800 (PST)
Date: Sun, 9 Nov 2025 20:21:42 -0600
From: Glenn Washburn <development@efficientek.com>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Broken gfxterm_menu tests
Message-ID: <20251109202142.6cbd1fc7@crass-HP-ZBook-15-G2>
In-Reply-To: <20131129145306.GE16321@riva.ucam.org>
References: <20131118152359.GA22921@riva.ucam.org> <528A3BE5.1010507@gmail.com>
 <20131118180059.GB22921@riva.ucam.org>
 <20131129145306.GE16321@riva.ucam.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2f;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gRnJpLCAyOSBOb3YgMjAxMyAxNDo1MzowNiArMDAwMApDb2xpbiBXYXRzb24gPGNqd2F0c29u
QHVidW50dS5jb20+IHdyb3RlOgoKPiBPbiBNb24sIE5vdiAxOCwgMjAxMyBhdCAwNjowMDo1OVBN
ICswMDAwLCBDb2xpbiBXYXRzb24gd3JvdGU6Cj4gPiBPbiBNb24sIE5vdiAxOCwgMjAxMyBhdCAw
NToxMDoxM1BNICswMTAwLCBWbGFkaW1pciAnz4YtY29kZXIvcGhjb2RlcicgU2VyYmluZW5rbyB3
cm90ZToKPiA+ID4gQ29saW4gV2F0c29uIHdyb3RlOgo+ID4gPiA+IElzIHRoaXMgc3BlY2lmaWMg
dG8gbXkgZW52aXJvbm1lbnQsIG9yIGlzIGl0IGhhcHBlbmluZyBmb3IgZXZlcnlvbmU/ICBJbgo+
ID4gPiA+IHRoZSBsYXR0ZXIgY2FzZSBJIGd1ZXNzIHRoZSBjaGVja3N1bXMgb3VnaHQgdG8gYmUg
dXBkYXRlZC4KPiA+ID4gCj4gPiA+IEp1ZGdpbmcgYnkgeW91ciBvdGhlciBjb21taXRzIHlvdSBk
b24ndCBoYXZlIGxvY2FsZXMgaW5zdGFsbGVkLiBUaGUKPiA+ID4gdGVzdHMgeW91IHBvaW50IGNo
ZWNrIGZvciBnZXR0ZXh0IGFtb25nIG90aGVyIHRoaW5ncy4KPiA+IAo+ID4gSSBjZXJ0YWlubHkg
aGF2ZSBsb2NhbGVzIGluc3RhbGxlZCBpbiBnZW5lcmFsLCBidXQgc2luY2UgSSdtIHJ1bm5pbmcK
PiA+IGZyb20gYSBjbGVhbiBnaXQgY2hlY2tvdXQgSSBkb24ndCBoYXZlIHBvLyoucG8gaW4gcGxh
Y2UuICBBcmUgeW91IHNheWluZwo+ID4gdGhhdCB0aGF0IHdvdWxkIGNhdXNlIHRoaXMgZmFpbHVy
ZT8KPiA+IAo+ID4gSSB0aGluayBvdXIgdGVzdHMgc2hvdWxkIHBhc3Mgd2hlbiBydW4gZnJvbSBh
IGNsZWFuIGdpdCBjaGVja291dCwKPiA+IHdpdGhvdXQgbmVlZGluZyB0byBmZXRjaCB0cmFuc2xh
dGlvbnMgZnJvbSBhbiBleHRlcm5hbCBzb3VyY2UuCj4gCj4gRm9yIHRoZSBsaWZlIG9mIG1lIEkg
Y2Fubm90IGdldCB0aGlzIHRvIHBhc3MuICBJIHRyaWVkIHJ1bm5pbmcKPiAuL2xpbmd1YXMuc2gg
Zmlyc3QsIGFuZCBwYXRjaGluZyBncnViLXNoZWxsIHRvIHBhc3MgLS1sb2NhbGUtZGlyZWN0b3J5
Cj4gdG8gZ3J1Yi1ta3Jlc2N1ZSBzbyB0aGF0IGl0J3MgZGVmaW5pdGVseSB1c2luZyB0aGUgUE8g
ZmlsZXMgZnJvbSB0aGUKPiBzb3VyY2UgZGlyZWN0b3J5OyBubyBsdWNrIGFzIHlldC4gIEFueSBo
ZWxwIHdvdWxkIGJlIGdyZWF0bHkKPiBhcHByZWNpYXRlZC4KPiAKPiAKPiBUaGF0IHNhaWQ6IEkg
cHJvcG9zZSB0aGF0IHdlIHNob3VsZCBvY2Nhc2lvbmFsbHkgcnVuIC4vbGluZ3Vhcy5zaCBhbmQK
PiBjb21taXQgdGhlIHJlc3VsdCB0byBnaXQuICBXaGlsZSB0aGVzZSBmaWxlcyBhcmUgYXV0b2dl
bmVyYXRlZCBmcm9tIG91cgo+IHBvaW50IG9mIHZpZXcgYW5kIG91ciBjb3BpZXMgd291bGRuJ3Qg
YmUgdGhlIGZ1cnRoZXN0LXVwc3RyZWFtIHZlcnNpb25zLAo+IHRoZXkgY2xlYXJseSBhcmVuJ3Qg
ZW50aXJlbHkgbWFjaGluZS1nZW5lcmF0ZWQgc28gSSB0aGluayBpdCBpcwo+IHJlYXNvbmFibGUg
dG8gc3RvcmUgdGhlbSBpbiByZXZpc2lvbiBjb250cm9sLiAgVGhpcyB3b3VsZCBoYXZlIGF0IGxl
YXN0Cj4gdGhlIGZvbGxvd2luZyBhZHZhbnRhZ2VzOgo+IAo+ICAqIE91ciBidWlsZCBwcm9jZXNz
ZXMgd291bGQgbm8gbG9uZ2VyIGJlIHZ1bG5lcmFibGUgdG8gYW4gZXh0ZXJuYWwKPiAgICBzZXJ2
ZXIgcG90ZW50aWFsbHkgZ29pbmcgZG93biBmb3IgYW4gZXh0ZW5kZWQgcGVyaW9kIG9mIHRpbWU7
IHdlJ2QgYmUKPiAgICBzdHVjayB3aXRoIG91dGRhdGVkIHRyYW5zbGF0aW9ucyB1bnRpbCBzb21l
Ym9keSBmaXhlZCBpdCBvciBjYW1lIHVwCj4gICAgd2l0aCBhIHdvcmthcm91bmQsIG9mIGNvdXJz
ZSwgYnV0IHRoYXQgdXN1YWxseSBpc24ndCBmYXRhbC4KPiAKPiAgKiBJdCB3b3VsZCBiZSBlYXNp
ZXIgdG8gbWFuYWdlIGJyYW5jaGVzIG9mIHN0YWJsZSByZWxlYXNlcywgcmF0aGVyIHRoYW4KPiAg
ICBhc3N1bWluZyB0aGF0IHRyYW5zbGF0aW9ucyBkb3dubG9hZGVkIGZvciB0cnVuayB3aWxsIG1h
dGNoIHRoZSBQT1QKPiAgICBmaWxlcyBmb3IgYSBzdGFibGUgcmVsZWFzZS4KPiAKPiAgKiBUZXN0
cyB3b3VsZCBiZSBhYmxlIHRvIHBhc3MgZnJvbSBhIGNsZWFuIGdpdCBjaGVja291dCB3aXRob3V0
IHJlbHlpbmcKPiAgICBvbiBhbiBleHRlcm5hbCBzZXJ2ZXIsIGltcHJvdmluZyBRQSByZWxpYWJp
bGl0eS4KPiAKPiAgKiBJdCB3b3VsZCBiZSBlYXNpZXIgdG8gbWFrZSBhbmQgdGVzdCBicmFuY2hl
cyB3aGlsZSBvZmZsaW5lLgo+IAo+ICAqIFRoZSB0cmFuc2xhdGlvbnMgc2hpcHBlZCB3aXRoIGEg
cmVsZWFzZSB0YXJiYWxsIGNvdWxkIGJlIHRhZ2dlZCBpbgo+ICAgIGdpdCBzbyB0aGF0IGl0J3Mg
ZWFzeSB0byBpbnZlc3RpZ2F0ZSBidWdzIGluIHRoZW0uCj4gCj4gICogRG93bnN0cmVhbSBkaXN0
cmlidXRvcnMgd291bGQgYmUgYWJsZSB0byB1c2UgZ2l0IGJyYW5jaGVzIHdpdGhvdXQKPiAgICBo
YXZpbmcgdG8gZmlsbCBpbiBhZGRpdGlvbmFsIGZpbGVzLiAgKFRoaXMgaGFzIGJlZW4gYSBsb3ct
bGV2ZWwKPiAgICBhbm5veWFuY2UgZm9yIG1lIGZvciBzb21lIHRpbWUuKQo+IAo+IFdoYXQgZG8g
eW91IHRoaW5rPwoKRGFuaWVsLCB0aGlzIGFsbCBzb3VuZHMgZW1pbmVudGx5IHJlYXNvbmFibGUu
IFRoZSBsaW5ndWFzLnNoIHNjcmlwdApzaG91bGQgYWx3YXlzIHRyeSB0byB1cGRhdGUgdGhlIHBv
IGZpbGVzIGFuZCBmYWxsYmFjayB0byB1c2luZyB0aGUKZXhpc3RpbmcgcG8gZmlsZXMgaWYgdGhh
dCBmYWlscywgd2hpY2ggaXQgYWxyZWFkeSBkb2VzLiBPbiByZWxlYXNlCmxpbmd1YXMuc2ggc2hv
dWxkIGJlIHJ1biB0byByZWxlYXNlIHdpdGggdGhlIG1vc3QgdXAtdG8tZGF0ZSB2ZXJzaW9uIG9m
CnRoZSBwbyBmaWxlcy4gVGhvc2UgdXBkYXRlZCBwbyBmaWxlcyBzaG91bGQgYmUgY29tbWl0dGVk
IGFzIHBhcnQgb2YgdGhlCnJlbGVhc2UuCgpTYWRseSwgQ29saW4gd2FzIG5vdCBzdWNjZXNzZnVs
IGFuZCBuZWl0aGVyIGhhcyBhbnlvbmUgZWxzZSBiZWVuIHNpbmNlLgoKR2xlbm4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
