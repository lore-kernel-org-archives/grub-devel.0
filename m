Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37795D116F3
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 16:08:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQ6Rl-0001tk-Jq; Mon, 01 Dec 2025 11:08:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cpfeiffer@rev-crew.info>)
 id 1vQ5up-00057i-Cg
 for grub-devel@gnu.org; Mon, 01 Dec 2025 10:34:16 -0500
Received: from mail.rev-crew.info ([2a01:4f8:162:346a::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cpfeiffer@rev-crew.info>)
 id 1vQ5un-0003DA-8w
 for grub-devel@gnu.org; Mon, 01 Dec 2025 10:34:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rev-crew.info;
 s=dkim-rsa; t=1764603243;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=KQjgW9S+4SMlGhic12+voUR2pFk3SzV8T7qYLmZKq/Q=;
 b=e/ps660w22kIf3xY4SZ3F0AuZ57xS7wMrOK7UfQc7AYEykJ2iotydpjPW6e+8UCe/LDuON
 WonfpgT+jIcJikweYrUy1OOMEoD+d5u3EmnQ+jlL55svVxTlgCq0/maKcCnAgWTgg7dg1N
 hxq8cXO42H+rT3VXDsl0A/5oEV8a1GDsE6NPza/vN+FQKDmA4J64h/YdigNa6lZqtaPQAs
 bdhWU2HjAoxl+dmBIfmWdtiMzOhomFDoorAq3yRnJvyk7vEun5/NO+Sj7FsfKaYS23iPDr
 +2CPMYRFugvYo8YbTDGGjQ3PBuzhrphss8Azpns10hLnwkojggrZoSiFk65vTQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=rev-crew.info;
 s=dkim-ed25519; t=1764603243;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=KQjgW9S+4SMlGhic12+voUR2pFk3SzV8T7qYLmZKq/Q=;
 b=xnyGrsu8IFBbNgUm+4pMLhZISLyF1jNtzn9PLiwR5g4qwgqbwYRX+h2/irIkxUDshBylsd
 XgsB9pD35atyBtCg==
Authentication-Results: ORIGINATING;
 auth=pass smtp.auth=cpfeiffer@rev-crew.info
 smtp.mailfrom=cpfeiffer@rev-crew.info
To: "'Christian Hesse'" <list@eworm.de>,
 "'Nicholas Vinson'" <nvinson234@gmail.com>
References: <cover.1763512485.git.nvinson234@gmail.com>	<cfd9b0f95bfcc91fb4e27059b2768468948068a1.1763512485.git.nvinson234@gmail.com>
 <20251201160247.6a1cebed@leda.eworm.net>
In-Reply-To: <20251201160247.6a1cebed@leda.eworm.net>
Subject: RE: [PATCH v2 1/1] Check linker for --image-base support
Date: Mon, 1 Dec 2025 16:34:02 +0100
Message-ID: <00c301dc62d7$ebfe8950$c3fb9bf0$@rev-crew.info>
MIME-Version: 1.0
Thread-Index: AQKMU7y5Bc4LX0GH/fz6MJ3v2T7smAFd0TnMASODfv+zmPgz4A==
Content-Language: en-gb
Received-SPF: pass client-ip=2a01:4f8:162:346a::3;
 envelope-from=cpfeiffer@rev-crew.info; helo=mail.rev-crew.info
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 01 Dec 2025 11:08:11 -0500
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
From: cpfeiffer--- via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: cpfeiffer@rev-crew.info, 'The development of GNU GRUB' <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2146858716317532522=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multipart message in MIME format.

--===============2146858716317532522==
Content-Language: en-gb
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=2.16.840.1.101.3.4.2.3;
	boundary="----=_NextPart_000_00BF_01DC62E0.4D297070"

This is a multipart message in MIME format.

------=_NextPart_000_00BF_01DC62E0.4D297070
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: 7bit

The issue seems to be that --image-base sets the base address of the ELF image 
(i.e. the text segment), whereas -Ttext sets the actual section start of it. 
See the documentation here 
https://sourceware.org/binutils/docs/ld/Options.html#index-image-base-address_002c-cmd-line
Given that .text is offset from the start of the file due to the ELF headers, 
it puts the actual address of .text to 0x9000 + offset, whereas -Ttext puts 
.text at 0x9000.

This becomes pretty clear in the readelf -e output:

--------------------------

ELF Header:
  Magic:   7f 45 4c 46 01 01 01 00 00 00 00 00 00 00 00 00
  Class:                             ELF32
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              EXEC (Executable file)
  Machine:                           Intel 80386
  Version:                           0x1
  Entry point address:               0x9074
  Start of program headers:          52 (bytes into file)
  Start of section headers:          37336 (bytes into file)
  Flags:                             0x0
  Size of this header:               52 (bytes)
  Size of program headers:           32 (bytes)
  Number of program headers:         2
  Size of section headers:           40 (bytes)
  Number of section headers:         8
  Section header string table index: 7

Section Headers:
  [Nr] Name              Type            Addr     Off    Size   ES Flg Lk Inf 
Al
  [ 0]                   NULL            00000000 000000 000000 00      0   0 
0
  [ 1] .text             PROGBITS        00009074 000074 006cb0 00 WAX  0   0 
1
  [ 2] .rodata           PROGBITS        0000fd40 006d40 001ae3 00   A  0   0 
32
  [ 3] .module_license   PROGBITS        00011824 008824 00000f 00   A  0   0 
4
  [ 4] .data             PROGBITS        00011840 008840 00093c 00  WA  0   0 
32
  [ 5] .bss              NOBITS          00012180 00917c 0077c4 00  WA  0   0 
32
  [ 6] .gnu_debuglink    PROGBITS        00000000 00917c 000018 00      0   0 
4
  [ 7] .shstrtab         STRTAB          00000000 009194 000043 00      0   0 
1
Key to Flags:
  W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
  L (link order), O (extra OS processing required), G (group), T (TLS),
  C (compressed), x (unknown), o (OS specific), E (exclude),
  D (mbind), p (processor specific)

Program Headers:
  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
  LOAD           0x000074 0x00009074 0x00009074 0x09108 0x108d0 RWE 0x20
  GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RW  0x10

 Section to Segment mapping:
  Segment Sections...
   00     .text .rodata .module_license .data .bss
   01


------------------------------

0x74 is 116, which is precisely 52 + 2 * 32. Expected is the following layout 
though:

Program Headers:
  Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
  LOAD           0x000080 0x00009000 0x00009000 0x090fc 0x108c4 RWE 0x20
  GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RW  0x10

 Section to Segment mapping:
  Segment Sections...
   00     .text .rodata .module_license .data .bss
   01

In this case, 0x74 gets increased to 0x20 to fit the alignment.

> -----Original Message-----
> From: Christian Hesse <list@eworm.de>
> Sent: 01 December 2025 16:03
> To: Nicholas Vinson <nvinson234@gmail.com>
> Cc: The development of GNU GRUB <grub-devel@gnu.org>; cpfeiffer@rev-
> crew.info
> Subject: Re: [PATCH v2 1/1] Check linker for --image-base support
>
> Nicholas Vinson <nvinson234@gmail.com> on Tue, 2025/11/18 19:38:
> > In several scenarios, configure tests assume it's safe to use
> > '-Wl,-Ttext,<address>', but starting with ld.lld-21, blindly using
> > that flag may result in configure-test failures due to ld.lld failing
> > to link. The failure is because ld.lld-21 no longer allows the
> > specified address is less than the base address.
> >
> > However, ld.lld-21+ and ld.bfd-2.44+ both provide support for the
> > --image-base flag making it preferable over the older `-Ttext` flag.
>
> This breaks the start address in i386-pc/kernel.img, which should be 0x9000,
> but became 0x9074.
>
> The error message is:
>
> /usr/bin/grub-install: error: `/usr/lib/grub/i386-pc/kernel.img' is
> miscompiled: its start address is 0x9074 instead of 0x9000: ld.gold bug?.
> --
> main(a){char*c=/*    Schoene Gruesse                         */"B?IJj;MEH"
> "CX:;",b;for(a/*    Best regards             my address:    */=0;b=c[a++];)
> putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

------=_NextPart_000_00BF_01DC62E0.4D297070
Content-Type: application/pkcs7-signature;
	name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="smime.p7s"

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgMFADCABgkqhkiG9w0BBwEAAKCCEycw
ggW7MIIDo6ADAgECAghXChGXQsTjzDANBgkqhkiG9w0BAQsFADBrMQswCQYDVQQGEwJJVDEOMAwG
A1UEBwwFTWlsYW4xIzAhBgNVBAoMGkFjdGFsaXMgUy5wLkEuLzAzMzU4NTIwOTY3MScwJQYDVQQD
DB5BY3RhbGlzIEF1dGhlbnRpY2F0aW9uIFJvb3QgQ0EwHhcNMTEwOTIyMTEyMjAyWhcNMzAwOTIy
MTEyMjAyWjBrMQswCQYDVQQGEwJJVDEOMAwGA1UEBwwFTWlsYW4xIzAhBgNVBAoMGkFjdGFsaXMg
Uy5wLkEuLzAzMzU4NTIwOTY3MScwJQYDVQQDDB5BY3RhbGlzIEF1dGhlbnRpY2F0aW9uIFJvb3Qg
Q0EwggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCnxsSlKaQs7+UYxbBQo29RO58KWsnC
SDgKwhygGH+RtYe5QD/dHWgfCIPVLR6IoPiPVo9tmQKSkBbVXwhsidfhrLwgwrHgg1GKaU0Allpv
L8BEfqMO5JHNWO7c+8ceRUfdJ7kIAZ+mIR31QS0vTP0oreCKrSK0VmWOhlSPk0Mp3jlGeKMwI7rN
8H0TV8Bd0oNrSEzEq5+AWls6vcmnIj+AJzNbDreKDF0HNwjLbNJ6RyJENcXMzC6O3Srtt31mDV9h
USJVG+NG4+M90DVimtuvFMhbocyJG+EwJvygmx+Bp0cfBOujOZIGn5nTv9PqT1CcGf6Whx48Zfaj
GCSDhhDnVD6oOnYkT4EhxeMPAviTlEcgu/7UDtNoud3EeoSC41NUed3bnNLyB5sutrw+7YVt7yUR
8pcaQmH3Spfoi7EQB/plgbKiOc/3PP8Y+8bxWotZ4gKse5LQThRPWUX2DF4oX7DoP0XPz6+bb/uE
03dalW+slISe7rzASo9Kk/hEIeIxRWFQThDY4zV8TBm03gW/owafyLXN5B/XFwYNepV0VQ1oGvwQ
G2JknW3glaDDlAdXDRTmvQX7uJ/m34vixud+lvZTxYA0UChY8BJQcRcwuuZ4Y7z0sq2bK7L+4TmM
XroLIJTee4O4/+NWjbcR6TuM8rHBXZ2kC0wr2bIY9bWfSwIDAQABo2MwYTAdBgNVHQ4EFgQUUtiI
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
+dxRHHizngYUk1EaTHUOcLFy4vQ0kxgbjb+GsNg6M2/6gZZIRk78JPdpotIwHnBNtkp9wPVH61Nq
dcP7kbPkyLXkNMTtAfydpmNnGqqHLEvUrK4iBpUPG9C09KOjm9OyhrT2uf5SLzJsee9g79r/rw4h
AgcsZtR3YI6fCbROJncmD+hgbHCck+9TWcNc1x5xZMgm8UXmoPamkkfceAlVV49QQ5jUTgqneTQH
yF1F2ExXmf47pEIoJMVxloRIXywQuB2uqcIs8/X6tfsMDynFmhfT/0mTrgQ6xt9DIsgmWuuhvZhL
ReWS7oeKxnyqscuGeTMXnLs7fjGZq0inyhnlznhA/4rl+WdNjNaO4jEvAgMBAAGjggH0MIIB8DAP
BgNVHRMBAf8EBTADAQH/MB8GA1UdIwQYMBaAFFLYiDrIn3hm7YnzezhwlMkCAjbQMEEGCCsGAQUF
BwEBBDUwMzAxBggrBgEFBQcwAYYlaHR0cDovL29jc3AwNS5hY3RhbGlzLml0L1ZBL0FVVEgtUk9P
VDBFBgNVHSAEPjA8MDoGBFUdIAAwMjAwBggrBgEFBQcCARYkaHR0cHM6Ly93d3cuYWN0YWxpcy5p
dC9hcmVhLWRvd25sb2FkMB0GA1UdJQQWMBQGCCsGAQUFBwMCBggrBgEFBQcDBDCB4wYDVR0fBIHb
MIHYMIGWoIGToIGQhoGNbGRhcDovL2xkYXAwNS5hY3RhbGlzLml0L2NuJTNkQWN0YWxpcyUyMEF1
dGhlbnRpY2F0aW9uJTIwUm9vdCUyMENBLG8lM2RBY3RhbGlzJTIwUy5wLkEuJTJmMDMzNTg1MjA5
NjcsYyUzZElUP2NlcnRpZmljYXRlUmV2b2NhdGlvbkxpc3Q7YmluYXJ5MD2gO6A5hjdodHRwOi8v
Y3JsMDUuYWN0YWxpcy5pdC9SZXBvc2l0b3J5L0FVVEgtUk9PVC9nZXRMYXN0Q1JMMB0GA1UdDgQW
BBS+l6mqhL+AvxBTfQky+eEuMhvPdzAOBgNVHQ8BAf8EBAMCAQYwDQYJKoZIhvcNAQELBQADggIB
ACab5xtZDXSzEgPp51X3hICFzULDO2EcV8em5hLfSCKxZR9amCnjcODVfMbaKfdUZXtevMIIZmHg
kz9dBan7ijGbJXjZCPP29zwZGSyCjpfadg5s9hnNCN1r3DGwIHfyLgbcfffDyV/2wW+XTGbhldna
zZsX892q+srRmC8XnX4ygg+eWL/AkHDenvbFuTlJvUyd5I7e1nb3dYXMObPu24ZTQ9/K1hSQbs7p
qecaptTUjoIDpBUpSp4Us+h1I4MAWonemKYoPS9f0y65JrRCKcfsKSI+1kwPSanDDMiydKzeo46X
rS0hlA5NzQjqUJ7UsuGvPtDvknqc0v03nNXBnUjejYtvwO3sEDXdUW5m9kjNqlQZXzdHumZJVqPU
GKTWcn9Hf3d7qbCmmxPXjQoNUuHg56fLCanZWkEO4SP1GAgIA7SyJu/yffv0ts7sBFrSTD3L2mCA
XM3Y8BfblvvDSf2bvySm/fPe9brmuzrCXsTxUQc1+/z5ydvzV3E3cLnUoSXP6XfXNyEVO6sPkcUS
nISHM798xLkCTB5EkjPCjPE2zs4v9L9JVOkkskvW6RnWWccdfR3fELNHL/kep8re6IbbYs8Hn5GM
0Ohs8CMDPYEox+QX/6/SnOfyaqqSilBonMQBstsymBBgdEKO+tTHHCMnJQVvZn7jRQ20wXgxMrvN
MYIEOzCCBDcCAQEwgZYwgYExCzAJBgNVBAYTAklUMRAwDgYDVQQIDAdCZXJnYW1vMRkwFwYDVQQH
DBBQb250ZSBTYW4gUGlldHJvMRcwFQYDVQQKDA5BY3RhbGlzIFMucC5BLjEsMCoGA1UEAwwjQWN0
YWxpcyBDbGllbnQgQXV0aGVudGljYXRpb24gQ0EgRzMCEAY3zVKe8AG4vhq9xInXrLQwDQYJYIZI
AWUDBAIDBQCgggJ1MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI1
MTIwMTE1MzQwMlowTwYJKoZIhvcNAQkEMUIEQAmC4seYdVBbH5+5/xcciA9DbuANXzrt93DFTv5q
grpe1l2RFUOA4GKNtr1b6Qf5I4Di2a6tYa070f7ocNYairswgZMGCSqGSIb3DQEJDzGBhTCBgjAL
BglghkgBZQMEASowCwYJYIZIAWUDBAEWMAoGCCqGSIb3DQMHMAsGCWCGSAFlAwQBAjAOBggqhkiG
9w0DAgICAIAwDQYIKoZIhvcNAwICAUAwCwYJYIZIAWUDBAIDMAsGCWCGSAFlAwQCAjALBglghkgB
ZQMEAgEwBwYFKw4DAhowgacGCSsGAQQBgjcQBDGBmTCBljCBgTELMAkGA1UEBhMCSVQxEDAOBgNV
BAgMB0JlcmdhbW8xGTAXBgNVBAcMEFBvbnRlIFNhbiBQaWV0cm8xFzAVBgNVBAoMDkFjdGFsaXMg
Uy5wLkEuMSwwKgYDVQQDDCNBY3RhbGlzIENsaWVudCBBdXRoZW50aWNhdGlvbiBDQSBHMwIQBjfN
Up7wAbi+Gr3EidestDCBqQYLKoZIhvcNAQkQAgsxgZmggZYwgYExCzAJBgNVBAYTAklUMRAwDgYD
VQQIDAdCZXJnYW1vMRkwFwYDVQQHDBBQb250ZSBTYW4gUGlldHJvMRcwFQYDVQQKDA5BY3RhbGlz
IFMucC5BLjEsMCoGA1UEAwwjQWN0YWxpcyBDbGllbnQgQXV0aGVudGljYXRpb24gQ0EgRzMCEAY3
zVKe8AG4vhq9xInXrLQwDQYJKoZIhvcNAQEBBQAEggEADLfU1+jGcfvHj9bCwslJC1n7qDh3kp9o
ry7sYUyamuH2UmVr1JFGi8z9b3V4L6prNplsrknqPBpLapXCKZGayrXyY+DdXclqaDCwD8a/gjSk
R7/zLEIi580K4njcXoPmnvO2d0U1TDJWAlcPooYVCi1BLDGT5Vs0z4oQgkw9fZXTrZewepeNOECX
RBP+jnVLopMLqrc0eEFF5KyCdfWKnl+IKOtkCOY1/+8FpVOyw2ceKFxE/u1GgxDFNFQXh1JFjUSZ
M4zISZ5BrGZ/Cl/jZkm0iq+4rWmZKAkbr0OJKCW4sLW+2DTmSPOgZ/6LhDlTa1qHBQcJrnTqW1u9
kmOdgwAAAAAAAA==

------=_NextPart_000_00BF_01DC62E0.4D297070--



--===============2146858716317532522==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2146858716317532522==--


