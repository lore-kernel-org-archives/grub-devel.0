Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUhDM-00084M-H6
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 06:46:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUhDL-00082c-97
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:46:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUhDI-0007zC-AB
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:46:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUhDI-0007z6-32
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:46:12 -0500
Received: from mx2.rz.ruhr-uni-bochum.de ([134.147.64.30])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <greffrath@leat.rub.de>) id 1JUhDH-0003xw-Ji
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:46:11 -0500
X-Queued: (qmail 32139 invoked by uid 281); 28 Feb 2008 11:46:10 -0000
X-Qmailscanner: from 134.147.252.214 by mx2.rz.ruhr-uni-bochum.de
	(envelope-from <greffrath@leat.rub.de>,
	uid 80) with qmail-scanner-2.01 (sophie: 3.05/2.71/4.27.  
	Clear:RC:1(134.147.252.214):. 
	Processed in 0.040626 secs); 28 Feb 2008 11:46:10 -0000
Received: from router.leat.ruhr-uni-bochum.de (134.147.252.214)
	by mx2.rz.ruhr-uni-bochum.de with SMTP; 28 Feb 2008 11:46:10 -0000
Received: from [134.147.55.45] (frodo.leat.ruhr-uni-bochum.de [134.147.55.45])
	by router.leat.ruhr-uni-bochum.de (8.12.2/8.12.2/SuSE Linux 0.6)
	with ESMTP id m1SBq11l003195
	for <grub-devel@gnu.org>; Thu, 28 Feb 2008 12:52:01 +0100
Message-ID: <47C69F1D.9090405@leat.rub.de>
Date: Thu, 28 Feb 2008 12:46:37 +0100
From: Fabian Greffrath <greffrath@leat.rub.de>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <47B3FCEC.6020107@leat.rub.de>
	<20080217134219.GB15576@thorin>	<47BEDCE2.3000301@leat.rub.de>
	<47BEEC03.9050902@leat.rub.de>	<20080224152237.GB25984@thorin>
	<47C28F0D.7090703@leat.rub.de>	<20080225142009.GJ14597@thorin>
	<47C66239.9020709@leat.rub.de>	<20080228101000.GA350@thorin>
	<47C68CBD.8020601@leat.rub.de> <20080228104156.GJ350@thorin>
In-Reply-To: <20080228104156.GJ350@thorin>
Content-Type: multipart/mixed; boundary="------------020404020809070301080108"
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: [NEW PATCH] Add option to grub-probe to accept system devices
 as arguments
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
X-List-Received-Date: Thu, 28 Feb 2008 11:46:15 -0000

This is a multi-part message in MIME format.
--------------020404020809070301080108
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Robert Millan schrieb:
> Ok.  Is there any mail for that waiting for input?  I lose track of things.

No problem, please find the script attached.

--------------020404020809070301080108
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
Z251Lm9yZy9saWNlbnNlcy8+LgoKaWYgWyAteCAiYHdoaWNoIG9zLXByb2JlciAyPi9kZXYv
bnVsbGAiIF0gOyB0aGVuCiAgT1NQUk9CRUQ9ImBvcy1wcm9iZXIgfCB0ciAnICcgJ14nIHwg
cGFzdGUgLXMgLWQgJyAnYCIKZmkKCmlmIFsgLW4gIiR7T1NQUk9CRUR9IiBdIDsgdGhlbgog
IGZvciBPUyBpbiAke09TUFJPQkVEfSA7IGRvCiAgICBERVZJQ0U9ImBlY2hvICR7T1N9IHwg
Y3V0IC1kICc6JyAtZiAxYCIKICAgIExPTkdOQU1FPSJgZWNobyAke09TfSB8IGN1dCAtZCAn
OicgLWYgMiB8IHRyICdeJyAnICdgIgogICAgTEFCRUw9ImBlY2hvICR7T1N9IHwgY3V0IC1k
ICc6JyAtZiAzIHwgdHIgJ14nICcgJ2AiCiAgICBCT09UPSJgZWNobyAke09TfSB8IGN1dCAt
ZCAnOicgLWYgNGAiCgogICAgaWYgWyAteiAiJHtMT05HTkFNRX0iIF0gOyB0aGVuCiAgICAg
IExPTkdOQU1FPSIke0xBQkVMfSIKICAgIGZpCgogICAgZWNobyAiRm91bmQgJHtMT05HTkFN
RX0gb24gJHtERVZJQ0V9IiA+JjIKICAgIAogICAgVEVTVERFVklDRT0iYGdydWItcHJvYmUg
LS10YXJnZXQ9ZGV2aWNlICQwYCIKICAgIGlmIFsgLW4gImBncnViLXByb2JlIC0tdGFyZ2V0
PWRyaXZlIC0tZGV2aWNlICR7VEVTVERFVklDRX0gMj4vZGV2L251bGxgIiBdIDsgdGhlbgog
ICAgICBjYXNlICIke0JPT1R9IiBpbgogICAgICAgIGNoYWluKQogICAgICAgICAgQ0hBSU5S
T09UPSJgZ3J1Yi1wcm9iZSAtLXRhcmdldD1kcml2ZSAtLWRldmljZSAke0RFVklDRX1gIgoK
ICAgICAgICAgIGNhdCA8PCBFT0YKbWVudWVudHJ5ICIke0xPTkdOQU1FfSAob24gJHtERVZJ
Q0V9KSIgewoJc2V0IHJvb3Q9JHtDSEFJTlJPT1R9CgljaGFpbmxvYWRlciArMQp9CkVPRgog
ICAgICAgIDs7CiAgICAgICAgbGludXgpCiAgICAgICAgICBpZiBbIC14ICJgd2hpY2ggbGlu
dXgtYm9vdC1wcm9iZXIgMj4vZGV2L251bGxgIiBdIDsgdGhlbgogICAgICAgICAgICBMSU5V
WFBST0JFRD0iYGxpbnV4LWJvb3QtcHJvYmVyICR7REVWSUNFfSB8IHRyICcgJyAnXicgfCBw
YXN0ZSAtcyAtZCAnICdgIgogICAgICAgICAgZmkKCiAgICAgICAgICBpZiBbIC1uICIke0xJ
TlVYUFJPQkVEfSIgXSA7IHRoZW4KICAgICAgICAgICAgZm9yIExJTlVYIGluICR7TElOVVhQ
Uk9CRUR9IDsgZG8KICAgICAgICAgICAgICBMUk9PVD0iYGVjaG8gJHtMSU5VWH0gfCBjdXQg
LWQgJzonIC1mIDFgIgogICAgICAgICAgICAgIExCT09UPSJgZWNobyAke0xJTlVYfSB8IGN1
dCAtZCAnOicgLWYgMmAiCiAgICAgICAgICAgICAgTExBQkVMPSJgZWNobyAke0xJTlVYfSB8
IGN1dCAtZCAnOicgLWYgMyB8IHRyICdeJyAnICdgIgogICAgICAgICAgICAgIExLRVJORUw9
ImBlY2hvICR7TElOVVh9IHwgY3V0IC1kICc6JyAtZiA0YCIKICAgICAgICAgICAgICBMSU5J
VFJEPSJgZWNobyAke0xJTlVYfSB8IGN1dCAtZCAnOicgLWYgNWAiCiAgICAgICAgICAgICAg
TFBBUkFNUz0iYGVjaG8gJHtMSU5VWH0gfCBjdXQgLWQgJzonIC1mIDYtIHwgdHIgJ14nICcg
J2AiCgogICAgICAgICAgICAgIExJTlVYUk9PVD0iYGdydWItcHJvYmUgLS10YXJnZXQ9ZHJp
dmUgLS1kZXZpY2UgJHtMQk9PVH1gIgoKICAgICAgICAgICAgICBpZiBbIC16ICIke0xMQUJF
TH0iIF0gOyB0aGVuCiAgICAgICAgICAgICAgICBMTEFCRUw9IiR7TE9OR05BTUV9IgogICAg
ICAgICAgICAgIGZpCgogICAgICAgICAgICAgIGNhdCA8PCBFT0YKbWVudWVudHJ5ICIke0xM
QUJFTH0gKG9uICR7REVWSUNFfSkiIHsKCXNldCByb290PSR7TElOVVhST09UfQoJbGludXgg
JHtMS0VSTkVMfSAke0xQQVJBTVN9CkVPRgogICAgICAgICAgICAgIGlmIFsgLW4gIiR7TElO
SVRSRH0iIF0gOyB0aGVuCiAgICAgICAgICAgICAgICBjYXQgPDwgRU9GCglpbml0cmQgJHtM
SU5JVFJEfQpFT0YKICAgICAgICAgICAgICBmaQogICAgICAgICAgICAgIGNhdCA8PCBFT0YK
fQpFT0YKICAgICAgICAgICAgZG9uZQogICAgICAgICAgZmkKICAgICAgICA7OwogICAgICAg
IGh1cmQpCiAgICAgICAgICAjIG5vdCB5ZXQuLi4KICAgICAgICA7OwogICAgICAgICopCiAg
ICAgICAgOzsKICAgICAgZXNhYwogICAgZmkKICBkb25lCmZpCgoK
--------------020404020809070301080108--


