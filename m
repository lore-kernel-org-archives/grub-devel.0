Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETqRW-000732-HK
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 20:44:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETqRV-00072x-61
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:44:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETqRU-00072l-OR
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:44:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETqRU-00072i-Ld
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:44:00 -0400
Received: from [72.14.204.193] (helo=qproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETqRU-00074J-RY
	for grub-devel@gnu.org; Sun, 23 Oct 2005 20:44:00 -0400
Received: by qproxy.gmail.com with SMTP id e14so173100qbc
	for <grub-devel@gnu.org>; Sun, 23 Oct 2005 17:43:59 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=qWfJkXM/P/3v1PU6nqQsXcJwr9q1Pf2JFOPIsMaIb/KnoNFsTuEEL1lE9wVsradKD3t5INdDCu+9myyEUrqkuC7k7KBrZ2wh19X9FPRCbQwxGyGyWbbxFI4AxHuJozXV2AsI2EvAGzge7VdVnl/hP2mkG+bkfzkp+OQ/i15CqyE=
Received: by 10.65.236.16 with SMTP id n16mr250927qbr;
	Sun, 23 Oct 2005 17:43:59 -0700 (PDT)
Received: by 10.65.154.16 with HTTP; Sun, 23 Oct 2005 17:43:59 -0700 (PDT)
Message-ID: <a6265da20510231743l56f802eapf252902e626ad3d@mail.gmail.com>
Date: Sun, 23 Oct 2005 20:43:59 -0400
From: Dennis Clarke <blastwave@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20051024001926.GD16993@panix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <6c133058b121311fc4d5992867264a45@penguinppc.org>
	<20051024001926.GD16993@panix.com>
Subject: Re: [PPC] quick test please? device tree path translation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Oct 2005 00:44:01 -0000

T24gMTAvMjMvMDUsIE1pa2UgU21hbGwgPHNtYWxsbUBwYW5peC5jb20+IHdyb3RlOgo+IE9uIFN1
biwgT2N0IDIzLCAyMDA1IGF0IDA1OjUzOjQ0UE0gLTA1MDAsIEhvbGxpcyBCbGFuY2hhcmQgd3Jv
dGU6Cj4gPiBIaSwgY291bGQgUFBDIHBlb3BsZSBnaXZlIHRoZSBhdHRhY2hlZCBzaGVsbCBzY3Jp
cHQgYSB0cnk/IEZvciBleGFtcGxlLAo+ID4gJCAuL29mcGF0aG5hbWUgL2Rldi9oZGEKPiA+IC9w
Y2lAODAwMDAwMDAvcGNpLWJyaWRnZUBkL3BjaS1hdGFAMS9AMC9kaXNrQDAKPiA+Cj4gU2VlbXMg
dG8gd29yayBmb3IgbWUuCj4gJCAuL29mcGF0aG5hbWUgL2Rldi9oZGEKPiAvcGNpQGYyMDAwMDAw
L21hYy1pb0AxNy9hdGEtNEAxZjAwMC9kaXNrQDAKPiAkIC4vb2ZwYXRobmFtZSAvZGV2L2hkYwoK
T24gYSBmcmVzaCBpbnN0YWxsIG9mIEZlZG9yYSBDb3JlIDQgb24gYSBQZWdhc29zICggR2VuZXNp
IE9EVyApIDoKCltkY2xhcmtlQHBwYyB+XSQgbHMgLWxhcCAvZGV2L2hkYQpicnctci0tLS0tICAx
IHJvb3QgZGlzayAzLCAwIE9jdCAyMiAxNzozOSAvZGV2L2hkYQpbZGNsYXJrZUBwcGMgfl0kIHVu
YW1lIC1hCkxpbnV4IHBwYy5ibGFzdHdhdmUub3JnIDIuNi4xMi0xLjE0NTZfRkM0ICMxIFRodSBT
ZXAgMjIgMDI6MjA6MTQgRURUCjIwMDUgcHBjIHBwYyBwcGMgR05VL0xpbnV4CltkY2xhcmtlQHBw
YyB+XSQgY2F0IC9wcm9jL2NwdWluZm8KcHJvY2Vzc29yICAgICAgIDogMApjcHUgICAgICAgICAg
ICAgOiA3NDQ3Lzc0NTcsIGFsdGl2ZWMgc3VwcG9ydGVkCmNsb2NrICAgICAgICAgICA6IDk5OU1I
egpyZXZpc2lvbiAgICAgICAgOiAwLjEgKHB2ciA4MDAyIDAxMDEpCmJvZ29taXBzICAgICAgICA6
IDY2NS42MAptYWNoaW5lICAgICAgICAgOiBDSFJQIFBlZ2Fzb3MyCltkY2xhcmtlQHBwYyB+XSQg
Li9vZnBhdGhuYW1lIC9kZXYvaGRhCjogYmFkIGludGVycHJldGVyOiBObyBzdWNoIGZpbGUgb3Ig
ZGlyZWN0b3J5CltkY2xhcmtlQHBwYyB+XSQKCnNvcnJ5IC4uIHRoYXQgaXMgd2hhdCBJIGdldCBo
ZXJlLgoKRGVubmlzCg==


