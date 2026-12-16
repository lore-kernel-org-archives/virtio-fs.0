Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391216;
	b=LTKl27Xcvhcw7YOATBeX71UXE5rmZR7S1euBTMTOc7pQAlJeJKMt7JuKB4yTxid/BCKQ
	 P+TG2JIf9tlDF/E2RFTu/rtu4qdX/Bu2Sbnb5BSWdCLPc6Orx3avODCEZymFJqHWuLDsD
	 NRy95myGi7P26GrBXjfs+C1htTsQePhPnlCt5f8hm+EpYxfSgxcrbJa7pyY2/QjHhA1rv
	 RkPDCevbCp9wxtuSYa+0NvGWTmQ2d13TkbF0gaDPyEyWqB+nR2YVkN/VUuXYZWl0E4WIH
	 vo/akCgKGq7djo0+7gfI3TwAx22wEDz4quswiMeLZm6eCqp17fmI7Fu3CvEuOclKphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391216;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hJ5vYLezm8hWVNbwl9pD04NNGtiB8JzeW4F2T1qihfY=;
	b=hemB0fiPQcenoVul+nR8LEl9ifSxR3aVBwYOyeNg9A+KSEos0B/x3JJO313zF5ACbcZ7
	 sO0nfcXTB00DpqEiePC0vLlJT5j8F/PDE12tGJ2krnaW3e6SfhrzZPEDsqU59cDnZulfL
	 iIVU/f1IouFKnG3hh+skStR6kONsn3obR2El1TgsxpJPOYmk5jxuL9jvy9E3NkqJbfIsz
	 J3ZA53uH6DXiR6Oq4N9gDz0mesNWwjfOoWQOLMC1vxlSeFwlOA3qdinfasHwUnwbQ45h/
	 MtCn0vW3a0H0rWXlJsTHfq2lilNxHJGhnjrnQ9ZQ/5tgiKN/k6/ohitM9MmZSDJO7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA49606A31D;
	Wed, 16 Dec 2026 03:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 96ff4880f8ff11f19a56ed5b684f684d-20261216
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_SJ_DIGIT_LEN
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:79599727-1f69-4a02-af00-301288952220,IP:10,
	URL:25,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:79599727-1f69-4a02-af00-301288952220,IP:10,UR
	L:25,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:94d42e20199539767f6120da37d248bc,BulkI
	D:2612161120104J6BSQ2J,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2|1,URL:11|95|82|1,File:nil,R
	T:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DK
	P:0,BRR:1,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_IBB,
	TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 96ff4880f8ff11f19a56ed5b684f684d-20261216
X-User: liwang@kylinos.cn
Received: from computer.. [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1446271185; Wed, 16 Dec 2026 11:20:05 +0800
From: Li Wang <liwang@kylinos.cn>
To: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	fuse-devel@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	virtio-fs@lists.linux.dev,
	Li Wang <liwang@kylinos.cn>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] virtiofs: fix lost reply due to unaligned cache line sharing
Date: Wed, 16 Dec 2026 11:19:39 +0800
Message-Id: <20261216031939.9219-1-liwang@kylinos.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261125093908.48619-1-liwang@kylinos.cn>
References: <20261125093908.48619-1-liwang@kylinos.cn>
X-Mailing-List: virtio-fs@lists.linux.dev
List-Id: <virtio-fs.lists.linux.dev>
List-Post: <mailto:virtio-fs@lists.linux.dev>
List-Help: <mailto:virtio-fs+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently virtio_fs_enqueue_req() maps fuse_req::out.h in place for
DMA_FROM_DEVICE. The object comes from the fuse_request slab, created
with alignment 0, so the allocator only guarantees ARCH_SLAB_MINALIGN.
out.h is 16 bytes and therefore shares a cache line with waitq.
request_wait_answer() updates waitq while that DMA mapping is active.

On a non-coherent DMA path, unmap of this partial line writebacks the
dirty cache line and then invalidates it. The waitq update stays, but
the reply the device stored in out.h is overwritten by the previous
contents of that line. Those contents are still the initial zeros of
the header. virtio_fs_verify_response() rejects the header, and the
request finishes with -EIO.

A virtio-fs device with cache-coherent DMA does not require that cache
maintenance. Losing the reply requires the device to write the buffer
through non-coherent DMA.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-41eaaf0f-0eb9-4809-99cf-5f83439eb848
Signed-off-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
---
Verified the issue and fix using a helper script that extracts the actual
struct fuse_req layout (offsetof, sizeof, alignof, and ARCH_DMA_MINALIGN)
from the kernel build configuration and simulates a non-coherent cache-line
writeback ("dc civac") when out.h and waitq share a 128-byte granule:
without the fix, a dirty line on waitq overwrites the response header;
with 128-byte alignment/isolation, the header is preserved.

 fs/fuse/dev.c        | 7 ++++++-
 fs/fuse/fuse_dev_i.h | 7 +++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..6ac1cdf15a21 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -2340,9 +2340,14 @@ static struct miscdevice fuse_miscdevice = {
 int __init fuse_dev_init(void)
 {
 	int err = -ENOMEM;
+	/*
+	 * The DMA group on out.h raises the struct alignment to
+	 * ARCH_DMA_MINALIGN where that exists.
+	 */
 	fuse_req_cachep = kmem_cache_create("fuse_request",
 					    sizeof(struct fuse_req),
-					    0, 0, NULL);
+					    __alignof__(struct fuse_req),
+					    0, NULL);
 	if (!fuse_req_cachep)
 		goto out;
 
diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
index a8eba46a3e51..aa817842ebd5 100644
--- a/fs/fuse/fuse_dev_i.h
+++ b/fs/fuse/fuse_dev_i.h
@@ -12,6 +12,7 @@
 #include <linux/wait.h>
 #include <linux/workqueue.h>
 #include <linux/fs.h>
+#include <linux/dma-mapping.h>
 
 /* Ordinary requests have even IDs, while interrupts IDs are odd */
 #define FUSE_INT_REQ_BIT (1ULL << 0)
@@ -90,11 +91,17 @@ struct fuse_req {
 		struct fuse_in_header h;
 	} in;
 
+	/*
+	 * virtiofs maps @out.h in place for DMA_FROM_DEVICE. Keep that
+	 * header on its own DMA granule and start @waitq on the next one.
+	 */
+	__dma_from_device_group_begin(out);
 	/** @out: The request output header */
 	struct {
 		/** @out.h: The request output header */
 		struct fuse_out_header h;
 	} out;
+	__dma_from_device_group_end(out);
 
 	/** @waitq: Used to wake up the task waiting for completion of request */
 	wait_queue_head_t waitq;
-- 
2.34.1

