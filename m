Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jimsm-0000GE-FQ
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2008 04:39:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jimsi-0000EJ-Qf
	for grub-devel@gnu.org; Mon, 07 Apr 2008 04:39:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jimsi-0000Dd-6C
	for grub-devel@gnu.org; Mon, 07 Apr 2008 04:39:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jimsh-0000DQ-NZ
	for grub-devel@gnu.org; Mon, 07 Apr 2008 04:39:11 -0400
Received: from mx3.rz.ruhr-uni-bochum.de ([134.147.64.33])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1Jimsh-0000T4-7Y
	for grub-devel@gnu.org; Mon, 07 Apr 2008 04:39:11 -0400
X-Queued: (qmail 14955 invoked by uid 271); 7 Apr 2008 08:39:09 -0000
X-Qmailscanner: from 134.147.252.214 by mx3.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.71/4.27.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.046904 secs); 07 Apr 2008 08:39:09 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx3.rz.ruhr-uni-bochum.de with SMTP; 7 Apr 2008 08:39:09 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m378ko1l021005; Mon, 7 Apr 2008 10:46:50 +0200
Message-ID: <47F9DDD2.8060101@leat.rub.de>
Date: Mon, 07 Apr 2008 10:39:46 +0200
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080228104156.GJ350@thorin>	<47C69F1D.9090405@leat.rub.de>	<20080228170738.GB26926@thorin>	<47C7C349.6040303@leat.rub.de>	<20080303210656.GD22431@thorin>	<47CE91CC.5010603@leat.rub.de>	<20080319143815.GA885@thorin>	<47E12ED2.2000302@leat.rub.de>	<20080319161025.GA4572@thorin>	<47E2363B.3020509@leat.rub.de>
	<20080320103626.GA10347@thorin> <47E8A979.8080009@leat.rub.de>
In-Reply-To: <47E8A979.8080009@leat.rub.de>
Content-Type: multipart/mixed; boundary="------------000009060402080407060508"
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: [NEW PATCH] os-prober output parser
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
X-List-Received-Date: Mon, 07 Apr 2008 08:39:13 -0000

This is a multi-part message in MIME format.
--------------000009060402080407060508
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Fabian Greffrath schrieb:
> Fine! However, should the script utilize the 'which' command or not?

Allright, since I haven't heard any further complaints regarding the 
usage of the 'which' command, here's my proposed script. Please remove 
the UTF-8 crap from the shebang line if it is still there.


2008-04-07  Fabian Greffrath  <fabian.greffrath@web.de>

	* util\grub.d\30_os-prober: New script. Use `os-prober' and
	`linux-boot-prober' (if installed) to detect other operating
	systems which are installed on the computer and add them to
	the boot menu.


-- 
Dipl.-Phys. Fabian Greffrath

Ruhr-Universität Bochum
Lehrstuhl für Energieanlagen und Energieprozesstechnik (LEAT)
Universitätsstr. 150, IB 3/134
D-44780 Bochum

Telefon: +49 (0)234 / 32-26334
Fax:     +49 (0)234 / 32-14227
E-Mail:  greffrath@leat.ruhr-uni-bochum.de

--------------000009060402080407060508
Content-Type: text/plain;
 name="30_os-prober"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="30_os-prober"

77u/IyEgL2Jpbi9zaCAtZQoKIyB1cGRhdGUtZ3J1YiBoZWxwZXIgc2NyaXB0LgojIENvcHly
aWdodCAoQykgMjAwNiwyMDA3LDIwMDggIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgojCiMgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CiMgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKIyB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgojIChhdCB5b3Vy
IG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCiMKIyBHUlVCIGlzIGRpc3RyaWJ1dGVkIGlu
IHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCiMgYnV0IFdJVEhPVVQgQU5ZIFdB
UlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKIyBNRVJDSEFO
VEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhl
CiMgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KIwojIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlCiMgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cu
Z251Lm9yZy9saWNlbnNlcy8+LgoKaWYgWyAteiAiYHdoaWNoIG9zLXByb2JlciAyPiAvZGV2
L251bGxgIiAtbyAteiAiYHdoaWNoIGxpbnV4LWJvb3QtcHJvYmVyIDI+IC9kZXYvbnVsbGAi
IF0gOyB0aGVuCiAgIyBtaXNzaW5nIG9zLXByb2JlciBhbmQvb3IgbGludXgtYm9vdC1wcm9i
ZXIKICBleGl0IDAKZmkKCk9TUFJPQkVEPSJgb3MtcHJvYmVyIDI+IC9kZXYvbnVsbCB8IHRy
ICcgJyAnXicgfCBwYXN0ZSAtcyAtZCAnICdgIgppZiBbIC16ICIke09TUFJPQkVEfSIgXSA7
IHRoZW4KICAjIGVtcHR5IG9zLXByb2JlciBvdXRwdXQsIG5vdGhpbmcgZG9pbmcKICBleGl0
IDAKZmkKCmZvciBPUyBpbiAke09TUFJPQkVEfSA7IGRvCiAgREVWSUNFPSJgZWNobyAke09T
fSB8IGN1dCAtZCAnOicgLWYgMWAiCiAgTE9OR05BTUU9ImBlY2hvICR7T1N9IHwgY3V0IC1k
ICc6JyAtZiAyIHwgdHIgJ14nICcgJ2AiCiAgTEFCRUw9ImBlY2hvICR7T1N9IHwgY3V0IC1k
ICc6JyAtZiAzIHwgdHIgJ14nICcgJ2AiCiAgQk9PVD0iYGVjaG8gJHtPU30gfCBjdXQgLWQg
JzonIC1mIDRgIgoKICBpZiBbIC16ICIke0xPTkdOQU1FfSIgXSA7IHRoZW4KICAgIExPTkdO
QU1FPSIke0xBQkVMfSIKICBmaQoKICBlY2hvICJGb3VuZCAke0xPTkdOQU1FfSBvbiAke0RF
VklDRX0iID4mMgoKICBjYXNlICR7Qk9PVH0gaW4KICAgIGNoYWluKQogICAgICBDSEFJTlJP
T1Q9ImBncnViLXByb2JlIC0tdGFyZ2V0PWRyaXZlIC0tZGV2aWNlICR7REVWSUNFfSAyPiAv
ZGV2L251bGxgIgoKICAgICAgY2F0IDw8IEVPRgptZW51ZW50cnkgIiR7TE9OR05BTUV9IChv
biAke0RFVklDRX0pIiB7CglzZXQgcm9vdD0ke0NIQUlOUk9PVH0KCWNoYWlubG9hZGVyICsx
Cn0KRU9GCiAgICA7OwogICAgbGludXgpCiAgICAgIExJTlVYUFJPQkVEPSJgbGludXgtYm9v
dC1wcm9iZXIgJHtERVZJQ0V9IDI+IC9kZXYvbnVsbCB8IHRyICcgJyAnXicgfCBwYXN0ZSAt
cyAtZCAnICdgIgogCiAgICAgIGZvciBMSU5VWCBpbiAke0xJTlVYUFJPQkVEfSA7IGRvCiAg
ICAgICAgTFJPT1Q9ImBlY2hvICR7TElOVVh9IHwgY3V0IC1kICc6JyAtZiAxYCIKICAgICAg
ICBMQk9PVD0iYGVjaG8gJHtMSU5VWH0gfCBjdXQgLWQgJzonIC1mIDJgIgogICAgICAgIExM
QUJFTD0iYGVjaG8gJHtMSU5VWH0gfCBjdXQgLWQgJzonIC1mIDMgfCB0ciAnXicgJyAnYCIK
ICAgICAgICBMS0VSTkVMPSJgZWNobyAke0xJTlVYfSB8IGN1dCAtZCAnOicgLWYgNGAiCiAg
ICAgICAgTElOSVRSRD0iYGVjaG8gJHtMSU5VWH0gfCBjdXQgLWQgJzonIC1mIDVgIgogICAg
ICAgIExQQVJBTVM9ImBlY2hvICR7TElOVVh9IHwgY3V0IC1kICc6JyAtZiA2LSB8IHRyICde
JyAnICdgIgoKICAgICAgICBMSU5VWFJPT1Q9ImBncnViLXByb2JlIC0tdGFyZ2V0PWRyaXZl
IC0tZGV2aWNlICR7TEJPT1R9IDI+IC9kZXYvbnVsbGAiCgogICAgICAgIGlmIFsgLXogIiR7
TExBQkVMfSIgXSA7IHRoZW4KICAgICAgICAgIExMQUJFTD0iJHtMT05HTkFNRX0iCiAgICAg
ICAgZmkKCiAgICAgICAgY2F0IDw8IEVPRgptZW51ZW50cnkgIiR7TExBQkVMfSAob24gJHtE
RVZJQ0V9KSIgewoJc2V0IHJvb3Q9JHtMSU5VWFJPT1R9CglsaW51eCAke0xLRVJORUx9ICR7
TFBBUkFNU30KRU9GCiAgICAgICAgaWYgWyAtbiAiJHtMSU5JVFJEfSIgXSA7IHRoZW4KICAg
ICAgICAgIGNhdCA8PCBFT0YKCWluaXRyZCAke0xJTklUUkR9CkVPRgogICAgICAgIGZpCiAg
ICAgICAgY2F0IDw8IEVPRgp9CkVPRgogICAgICBkb25lCiAgICA7OwogICAgaHVyZHwqKQog
ICAgICBlY2hvICIgICR7TE9OR05BTUV9IGlzIG5vdCB5ZXQgc3VwcG9ydGVkIGJ5IHVwZGF0
ZS1ncnViLiIgPiYyCiAgICA7OwogIGVzYWMKZG9uZQo=
--------------000009060402080407060508--


