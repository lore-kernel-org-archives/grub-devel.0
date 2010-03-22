Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NtgUk-0006A2-L2
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2010 08:12:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NtgUi-00068g-BU
	for grub-devel@gnu.org; Mon, 22 Mar 2010 08:12:32 -0400
Received: from [140.186.70.92] (port=33586 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NtgUg-00067M-Cy
	for grub-devel@gnu.org; Mon, 22 Mar 2010 08:12:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NtgUe-00039O-SB
	for grub-devel@gnu.org; Mon, 22 Mar 2010 08:12:30 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:42795)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NtgUe-00039B-Nw
	for grub-devel@gnu.org; Mon, 22 Mar 2010 08:12:28 -0400
Received: by vws20 with SMTP id 20so1859427vws.0
	for <grub-devel@gnu.org>; Mon, 22 Mar 2010 05:12:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=hE0hEz3U3yOT6Ccb+071GhZSVox0vfW+mdmgLSQ06+M=;
	b=woKgA+6TgTHUr0cjkLrdNy30HPG0uSi6Bxwu95Ih5TuW+tOyAVDYUM6avWrKY2wb/z
	gse5EgjslCU0qUQh99VSDTwn3FysjAt/FrHMUvprhU8orz+ke0Rjo1poqqDpdhYSwEyQ
	9CQjJnQhSpyYkyS1G8dIb21rq8J1tCSo9mbOI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=FkW3eMmv2ZwAMytEAbUtiX9SKXYgCUUm05t98RSpFkkhpYd8PdJynLFrUeHiaRXctR
	CHn6jO7cK0DK2BaLwC74T9oaAKdhaHtsadYpvSsI3Zvx8XDcWJmD14ebxCRWWPbw/34n
	K+Z5lLS+wKzCrCcbUSlErRTa7W1n2pDhZe+nc=
MIME-Version: 1.0
Received: by 10.220.125.18 with SMTP id w18mr880538vcr.176.1269259947353; Mon, 
	22 Mar 2010 05:12:27 -0700 (PDT)
Date: Mon, 22 Mar 2010 17:42:27 +0530
Message-ID: <d019d53c1003220512o4bf8b4bdhfb3d56b0364f14bf@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636e1edbb4a29570482629c2b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] A testcase for blank lines in grub script (debian bug 
	#572302)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 22 Mar 2010 12:12:32 -0000

--001636e1edbb4a29570482629c2b
Content-Type: text/plain; charset=ISO-8859-1

Hi,


Attached is a test case for the bug #572302, blank lines being not
accepted by grub-script.   It is also pushed into
branches/blanklines-test branch.


-- 
bvk.chaitanya

--001636e1edbb4a29570482629c2b
Content-Type: text/plain; charset=US-ASCII; name="blanklines-test.patch.txt"
Content-Disposition: attachment; filename="blanklines-test.patch.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g738iu6y0

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkKIyByZXZpc2lv
bl9pZDogYnZrLmdyb3Vwc0BnbWFpbC5jb20tMjAxMDAzMjIwODI0NDUtb29hMnB6cjdxMzJlZDMw
YgojIHRhcmdldF9icmFuY2g6IGZpbGU6Ly8vaG9tZS9idmsvV29yay9ncnViMi9tYWlubGluZS8K
IyB0ZXN0YW1lbnRfc2hhMTogOTIzNDFmOWRhYWJiOGQ5MDU1ODMyZjY0ODIyYjYxNDQzNWMyOWY0
OAojIHRpbWVzdGFtcDogMjAxMC0wMy0yMiAxNzo0MDoxMSArMDUzMAojIGJhc2VfcmV2aXNpb25f
aWQ6IGJ2ay5ncm91cHNAZ21haWwuY29tLTIwMTAwMzE0MTcwNzE3LVwKIyAgIHE4cHBpaHpneWp5
aWZja2UKIyAKIyBCZWdpbiBwYXRjaAo9PT0gbW9kaWZpZWQgZmlsZSAnY29uZi90ZXN0cy5ybWsn
Ci0tLSBjb25mL3Rlc3RzLnJtawkyMDEwLTAxLTIyIDEzOjM3OjI3ICswMDAwCisrKyBjb25mL3Rl
c3RzLnJtawkyMDEwLTAzLTIyIDA4OjI0OjQ1ICswMDAwCkBAIC01MCw2ICs1MCw5IEBACiBjaGVj
a19TQ1JJUFRTICs9IGdydWJfc2NyaXB0X3ZhcnMxCiBncnViX3NjcmlwdF92YXJzMV9TT1VSQ0VT
ID0gdGVzdHMvZ3J1Yl9zY3JpcHRfdmFyczEuaW4KIAorY2hlY2tfU0NSSVBUUyArPSBncnViX3Nj
cmlwdF9ibGFua2xpbmVzCitncnViX3NjcmlwdF9ibGFua2xpbmVzX1NPVVJDRVMgPSB0ZXN0cy9n
cnViX3NjcmlwdF9ibGFua2xpbmVzLmluCisKICMgTGlzdCBvZiB0ZXN0cyB0byBleGVjdXRlIG9u
ICJtYWtlIGNoZWNrIgogIyBTQ1JJUFRFRF9URVNUUyAgICA9IGV4YW1wbGVfc2NyaXB0ZWRfdGVz
dAogIyBTQ1JJUFRFRF9URVNUUyAgICs9IGV4YW1wbGVfZ3J1Yl9zY3JpcHRfdGVzdApAQCAtNTks
NiArNjIsNyBAQAogU0NSSVBURURfVEVTVFMgID0gZ3J1Yl9zY3JpcHRfZWNobzEKIFNDUklQVEVE
X1RFU1RTICs9IGdydWJfc2NyaXB0X2VjaG9fa2V5d29yZHMKIFNDUklQVEVEX1RFU1RTICs9IGdy
dWJfc2NyaXB0X3ZhcnMxCitTQ1JJUFRFRF9URVNUUyArPSBncnViX3NjcmlwdF9ibGFua2xpbmVz
CiAKICMgZGVwZW5kZW5jaWVzIGJldHdlZW4gdGVzdHMgYW5kIHRlc3RpbmctdG9vbHMKICQoU0NS
SVBURURfVEVTVFMpOiBncnViLXNoZWxsIGdydWItc2hlbGwtdGVzdGVyCgo9PT0gYWRkZWQgZmls
ZSAndGVzdHMvZ3J1Yl9zY3JpcHRfYmxhbmtsaW5lcy5pbicKLS0tIHRlc3RzL2dydWJfc2NyaXB0
X2JsYW5rbGluZXMuaW4JMTk3MC0wMS0wMSAwMDowMDowMCArMDAwMAorKysgdGVzdHMvZ3J1Yl9z
Y3JpcHRfYmxhbmtsaW5lcy5pbgkyMDEwLTAzLTIyIDA4OjI0OjQ1ICswMDAwCkBAIC0wLDAgKzEs
MTQgQEAKKyMhIC9iaW4vc2ggLWUKKworQGJ1aWxkZGlyQC9ncnViLXNjcmlwdC1jaGVjayA8PEVP
RgorIyBjb21tZW50IDEKKworY29tbWFuZDEgYXJnMQorCitjb21tYW5kMiBhcmcyCisKKworCits
YXN0IGNvbW1hbmQKKyMgY29tbWVudCAyCitFT0YKCiMgQmVnaW4gYnVuZGxlCkl5QkNZWHBoWVhJ
Z2NtVjJhWE5wYjI0Z1luVnVaR3hsSUhZMENpTUtRbHBvT1RGQldTWlRXUWVjVnY0QUFnOWZnRUFR
ZUd2LzkxOG8KM3dDLy8vL3dVQVIrNkhkakRQVzdLRTNad2trcHBtaUF5R21US2FhZXFadENZazlS
dFI2akUycDZnU2tDbnFiQVNUMm9tVXpSRElEVAphQUNNbVJoRlBVUFV5Q1pvakJBWWdBWkdRTWdO
QVpUVlBhcDZob0JvQUFHZ0dtZ0FBQUpJZ2dtQlQxTnBNYWpVOUFnRFFBeWFCb1lMCnZ0M2NZYUV2
RjhqdmJ1RzM1N0svaHRtdFJ1ejU3NVNGVXlVNjc1a2FHVHdrb1krME9VUVJVbkVCRktIejBBQlZY
QVhwaUlYaUJBbU0KbWd1M05FNTEvelp4T0NxOHNmVWFiOWhXeU9FbkN2bExqVlcvRFhVVEtrN0pH
aTZwc2VHNGJ3NVBDNDVQRU1CZ05MelpaSjdPUEhvQQpnc3JyTjVybjRvV0NGSkZxdHAwUGZxbko3
c0NrRGF6SUM3WXlBdlREUWQwS1J6a1RGTkozVTFBRlByS0FrcWtvTnhPWENpYmxaK3JkCjN0SFMy
NFFUamdnSFJRa3hOWS9seGlERzBlOUlRWG9MNHg2cjNwRWFNQ3lSL3VLOVh2eFNyR3RySGVUOG93
MlN5ME9KaWN2SGQ0dzEKMDBSbUlxY1l4QkdzTndqUWJlSW5hYWE4OHBWaUwyZW9lVDExYTcwVUly
cHpLN1FMQVBJekxjcDFtUWptUXVnQ0VabDk1WmNhcmNSegpDdm1qc1A2YVNXZDJlZVJJaU1FWXV1
ZzBmR1lGd0ZBOUphVEwxeW1jTFpFOVdUTHpBWW9hYlF3a01yRzRxNXdTeGErUkpNS0N4dTlnClRM
UXoxYUN6VkJ4TTByNUJWUkpWS2FBam0wWHpwYTFnY3EyR1l0czJBWURuR3BhS1VnbERmYVkxZ1dI
ampFb3R0bWk2MVRpSVBuZEkKNjJzeHJsTWRsVTBXR0VUZ3ByWk5TVWc1QzdwS2ZWYVoxZ3A2bW85
Q0VpYkh6YmF2VWRzeUY0MWxLdU16V2N6ZHB2YlVLSnd3ekRiTwpudnlNVnlINGltL1Z6M0l6NWVT
ZkI4dkhsMlRxTzZ1ZTY5YndtNjFKYUd5TXdvT2ZFbG9FU0NCb09hRUFRUlFxNzh6ZGVtN3hPd0VZ
ClNESjR2aDlWTzBnUm14WDB2SXlRUXFqaWRtVE1UYnVCdk44LzNNOEEvQkdTSlBmWFZOSWZVdng1
K1VNb0xSWGdvR2trVUwzY2g5eEoKVUZZbTh4Y3l1enB5NGR2ZEtXbHErdGZkQzJUR010ZC9VZ3Nx
K1k5TVhpQldXV09SQ1lZdkZEOGFvckZxZ2h0bXVHQmgvTXd1SkRwTwpRUTlLdkhjV21Zclo0OGtS
dDEzeW5OQVcrQUZoandPaXZ0YzBEakRWWkRoYTNxNHlHNWVhWUpwOE5lckFscWpKSlVvWkR4djFF
YmpZClgxVFpUTVNDeXluTmVjNlRzTFdYWWQrSmtXRmd0eUZzUW43amE0YzYvcnFVbG10bkNvOVpZ
REtveFZ3dE1aZHU5RFFOeFZpc1dkQzQKZDRvaWlnYnpMZkJEa3BlMnFlNVFqS2d4Mm94MjNTUml3
NExNcWlGUFFuVzBPOGhsc3FSV2cwb1drTUlZbkJRZ203UXlzRVRGS0RMUApwdHYraUY2SVdkYUU4
Y1ZYaDBDaEZLU2tLQXpMZ1JDQ0lNa3pjMEVHUUVHQmsvRnRwTUNyYWtFMGRqMUFSS2VsRExmMVFW
VWtLL3hMCjhHR0NDbFFIYXRibElKVkEzQVhtQitySmpXczhycGtCSnFHMXlKWFhrakRQeHlRQ1Fj
aHF0cVdDQ3JtSVFHRkNyQ3dCcEJSTGRGeEwKeXZUS1EwSTVpZ3hReHNOUzR0WFd5b1F5RzZZTmJj
OEhTYzdRanFaNHZUUlo2eTVzRWI4cmN0MVJxUmVESWc0WHVneDV1RTZVTC9IQQpxV3RGQ0YzREcr
ek1YVVlIc1VrY2FtVTBxNUtPa0QvaTdraW5DaElBODRyZndBPT0K
--001636e1edbb4a29570482629c2b--


